@icon("res://addons/at-icons/node2d/skull.svg")
class_name Enemy
extends CharacterBody2D

signal projectile_fired(projectile: Node2D)

const FIRE_TIME := 0.25 # seconds on fire

@export var health_bar: ProgressBar
@export var death_fx: PackedScene
@export_category("Movement")
@export var wander_speed: float = 50.0
@export var chase_speed: float = 150.0
@export_category("Health")
@export var _health: float = 3.0

var state := RefCounted.new():
	set(value):
		state = value
		if state.has_method("on_enter"):
			state.on_enter()

@onready var _sprite: AnimatedSprite2D = $Sprite
@onready var _hit_sound_player: AudioStreamPlayer2D = $HitSoundPlayer

# Supress warnings for "unused private vars"
# since they are used in states.
@warning_ignore_start("unused_private_class_variable")
@onready var _movement_timer: Timer = $MovementTimer
@onready var _enemy_attack: Attack = $EnemyAttack
@onready var _player_detector: PlayerDetector = $PlayerDetector
@warning_ignore_restore("unused_private_class_variable")


func _ready() -> void:
	health_bar.visible = false
	state = WanderState.new(self)
	health_bar.visible = false


func _physics_process(_delta: float) -> void:
	_sprite.play("walk")
	move_and_slide()


func _on_hit(damage_amount: float) -> void:
	_health -= damage_amount
	health_bar.visible = true
	_hit_sound_player.play()
	if health_bar:
		health_bar.value = _health
	if _health <= 0:
		var fx: Node2D = death_fx.instantiate()
		add_sibling(fx)
		fx.global_position = global_position
		queue_free()
	else:
		_sprite.play("hit")
		await get_tree().create_timer(FIRE_TIME).timeout


## Godot does not see the timer being used in the wander state.
## The timer is never on unless it is actively being detected in that state.
func _on_wander_timer_timeout() -> void:
	pass


func _on_projectile_fired(projectile: Node2D):
	projectile_fired.emit(projectile)


# ------- STATE MACHINE ------- #


class State extends RefCounted:
	
	var _enemy: Enemy
	var _player_detector: PlayerDetector
	var _movement_timer: Timer
	
	
	func _init(enemy: Enemy):
		_enemy = enemy
		_player_detector = enemy._player_detector
		_movement_timer = enemy._movement_timer


class WanderState extends State:
		
		
	func on_enter() -> void:
		_movement_timer.timeout.connect(_on_movement_timer_timeout)
		_player_detector.player_detected.connect(_on_player_detected)
	
	
	func _on_movement_timer_timeout():
		_enemy.velocity.x = randi_range(-1, 1) * _enemy.wander_speed
		_enemy.velocity.y = randi_range(-1, 1) * _enemy.wander_speed
	
	
	func _on_player_detected(_player_location: Node2D):
		_enemy._state = ChaseState.new(_enemy)


class ChaseState extends State:
	
	
	func on_enter():
		_player_detector.player_not_detected.connect(_on_no_player_detected)
		_movement_timer.timeout.connect(_on_movement_timer_timeout)
		_movement_timer.start()
	
	
	func _on_movement_timer_timeout():
		var _closest_player := _player_detector.get_nearest_player()
		var direction: Vector2 = _enemy.global_position.direction_to(_closest_player.global_position)
		_enemy.velocity = direction * _enemy.chase_speed
		_enemy._sprite.play("attack")
		await _enemy._sprite.animation_finished
		_enemy._enemy_attack.attack()
		_enemy._sprite.play("walk")
	
	
	func _on_no_player_detected():
		_enemy.velocity.x = 0
		_enemy.velocity.y = 0
		_enemy.state = WanderState.new(_enemy)

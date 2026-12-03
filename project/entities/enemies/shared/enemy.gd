@icon("res://addons/at-icons/node2d/skull.svg")
class_name Enemy
extends CharacterBody2D

signal projectile_fired(projectile: Node2D)

const TIME_HIT := 0.25 # seconds stunned after hit

@export var _hit_sound_player: AudioStreamPlayer2D
@export var _movement_timer: Timer
@export var _damage_bar: TextureProgressBar
@export var _health_bar: TextureProgressBar
@export_category("Graphics")
@export var sprite: Sprite2D
@export var animation_player: AnimationPlayer
@export_category("Health")
@export var health := 3.0
@export var death_fx: PackedScene
@export_category("Movement")
@export var wander_speed := 50.0
@export var chase_speed := 150.0
@export var thinking_time := 1.0
@export_category("Attack")
@export var enemy_attack: Attack

var facing_right := true
var _state := RefCounted.new():
	set(value):
		_state = value
		if _state.has_method("on_enter"):
			_state.on_enter()

var _damage_tween: Tween

# Supress warnings for "unused private vars"
# since they are used in states.
@warning_ignore_start("unused_private_class_variable")
@onready var _player_detector: PlayerDetector = $PlayerDetector

@warning_ignore_restore("unused_private_class_variable")


func _ready() -> void:
	_health_bar.visible = false
	_damage_bar.visible = false
	_health_bar.max_value = health
	_damage_bar.max_value = health
	_health_bar.value = health
	_damage_bar.value = health
	_state = WanderState.new(self)
	_health_bar.visible = false
	_damage_bar.visible = false
	_movement_timer.wait_time = thinking_time
	animation_player.play("walk")


func _physics_process(_delta: float) -> void:
	move_and_slide()
	sprite.flip_h = (velocity.x > 0.0) == facing_right


func _on_hit(damage_amount: float, source: Node) -> void:
	health -= damage_amount
	_health_bar.visible = true
	_damage_bar.visible = true
	_hit_sound_player.play()
	health = max(health, 0.0)
	_update_health_bars()
	if health <= 0:
		var fx: Node2D = death_fx.instantiate()
		add_sibling(fx)
		fx.global_position = global_position
		queue_free()
	else:
		if source is WaterProjectile:
			animation_player.play("sopping")
		elif source is FireProjectile:
			animation_player.play("fuming")
		elif source is ShockProjectile:
			animation_player.play("frazzled")
		_state = HitState.new(self)


func _update_health_bars() -> void:
	var previous_health := _health_bar.value
	_health_bar.value = health
	
	if _damage_tween and _damage_tween.is_running():
		_damage_tween.kill()
	
	if health >= previous_health:
		_damage_bar.value = health
		return
	
	_damage_tween = create_tween()
	_damage_tween.tween_interval(0.2)
	_damage_tween \
			.tween_property(_damage_bar, "value", health, 0.65) \
			.set_trans(Tween.TRANS_CUBIC) \
			.set_ease(Tween.EASE_OUT)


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
		_move()
	
	
	func _on_movement_timer_timeout():
		if _enemy.enemy_attack.is_in_range():
			_enemy._state = AttackState.new(_enemy)
		else:
			_move()
	
	
	func _move():
		var _closest_player := _player_detector.get_nearest_player()
		if _closest_player:
			var direction: Vector2 = _enemy.global_position.direction_to(
				_closest_player.global_position
			)
			_enemy.velocity = direction * _enemy.chase_speed
			_enemy.animation_player.play("walk")
	
	
	func _on_no_player_detected():
		_enemy.velocity.x = 0
		_enemy.velocity.y = 0
		_enemy._state = WanderState.new(_enemy)
	
	
class AttackState extends State:
	func on_enter():
		_enemy.animation_player = _enemy.animation_player
		_enemy.enemy_attack.attack_finished.connect(_on_attack_finished)
		_attack()
	
	
	func _attack():
		_enemy.enemy_attack.attack()
		_enemy.velocity.x = 0.0
		_enemy.velocity.y = 0.0
		_enemy.animation_player.play("attack")
	
	
	func _on_attack_finished():
		_enemy._state = ChaseState.new(_enemy)
	
	
class HitState extends State:
	func on_enter():
		_enemy.velocity.x = 0.0
		_enemy.velocity.y = 0.0
		await _enemy.get_tree().create_timer(_enemy.TIME_HIT).timeout
		_enemy._state = ChaseState.new(_enemy)

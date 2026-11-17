@icon("res://addons/at-icons/node2d/dragon.svg")
class_name Enemy
extends CharacterBody2D

signal projectile_fired(projectile: Node2D, location: Vector2, fire_angle: float)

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

@onready var movement_timer: Timer = %MovementTimer
@onready var enemy_attack: Node2D = %EnemyAttack
@onready var player_detector: PlayerDetector = %PlayerDetector
@onready var _sprite: Sprite2D = %Sprite
@onready var _sprite_on_fire: Sprite2D = %SpriteOnFire
@onready var _hit_sound_player: AudioStreamPlayer2D = %HitSoundPlayer
@onready var animation_player: AnimationPlayer = %Sprite/AnimationPlayer



func _ready() -> void:
	health_bar.visible = false
	state = WanderState.new(self)
	health_bar.visible = false


func _physics_process(_delta: float) -> void:
	animation_player.play("walk")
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
		_sprite.hide()
		_sprite_on_fire.show()
		await get_tree().create_timer(FIRE_TIME).timeout
		_sprite.show()
		_sprite_on_fire.hide()


## Godot does not see the timer being used in the wander state.
## The timer is never on unless it is actively being detected in that state.
func _on_wander_timer_timeout() -> void:
	pass


func _on_projectile_fired(projectile: Node2D, location: Vector2, fire_angle: float):
	projectile_fired.emit(projectile, location, fire_angle)

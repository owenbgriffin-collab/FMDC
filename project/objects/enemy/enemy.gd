@icon("res://addons/at-icons/node2d/dragon.svg")
class_name Enemy
extends CharacterBody2D

signal died

const FIRE_TIME := 0.25 # seconds on fire

@export_category("Health")
@export var _health: float = 3.0
@export var health_bar: ProgressBar

@onready var _hit_sound_player := $HitSoundPlayer


signal projectile_fired(
		projectile: Node2D, 
		location: Vector2, 
		fire_angle: float)

@export_category("Movement")
@export var wander_speed: float = 50.0
@export var chase_speed: float = 150.0


var _state = RefCounted.new():
	set(value):
		_state = value
		if _state.has_method("on_enter"):
			_state.on_enter()

@onready var movement_timer := $MovementTimer
@onready var enemy_attack := $EnemyAttack
@onready var player_detector := $PlayerDetector
@onready var sprite := $Sprite
@onready var sprite_on_fire := $SpriteOnFire


func _ready() -> void:
	health_bar.visible = false
	_state = WanderState.new(self)
	enemy_attack.projectile_fired.connect(_on_projectile_fired)
	health_bar.visible = false


func _physics_process(_delta: float) -> void:
	move_and_slide()


func _on_hit(damage_amount: float) -> void:
	_health -= damage_amount
	health_bar.visible = true
	_hit_sound_player.play()
	if health_bar:
		health_bar.value = _health
	if _health <= 0:
			died.emit()
			queue_free()
	else:
		sprite.hide()
		sprite_on_fire.show()
		await get_tree().create_timer(FIRE_TIME).timeout
		sprite.show()
		sprite_on_fire.hide()


## Godot does not see the timer being used in the wander state.
## The timer is never on unless it is actively being detected in that state.
func _on_wander_timer_timeout() -> void:
	pass


func _on_projectile_fired(projectile: Node2D, location: Vector2, fire_angle: float):
	projectile_fired.emit(projectile, location, fire_angle)

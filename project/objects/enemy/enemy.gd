@icon("res://addons/at-icons/node2d/dragon.svg")
class_name Enemy
extends CharacterBody2D

@export_category("Healht")
@export var _health: float = 3.0
@export var health_bar: ProgressBar


func _ready():
	health_bar.visible = false
signal projectile_fired(
		projectile: Node2D, 
		location: Vector2, 
		fire_angle: float)

@export_category("Health")
@export var _health: float = 3.0
@export var health_bar: ProgressBar

@export_category("Movement")
@export var wander_speed: float = 50.0
@export var chase_speed: float = 150.0


var _state = RefCounted.new:
	set(value):
		_state = value
		if _state.has_method("on_enter"):
			_state.on_enter()

@onready var movement_timer := $MovementTimer
@onready var enemy_attack := $EnemyAttack
@onready var player_detector := $PlayerDetector


func _ready() -> void:
	_state = WanderState.new(self)
	enemy_attack.projectile_fired.connect(_on_projectile_fired)
	health_bar.visible = false


func _physics_process(_delta: float) -> void:
	move_and_slide()


func _on_hit(damage_amount: float) -> void:
	_health -= damage_amount
	health_bar.visible = true
	if health_bar:
		health_bar.value = _health
	if _health <= 0:
		_health -= damage_amount
		if _health <= 0.0:
			queue_free()


## Godot does not see the timer being used in the wander state.
## The timer is never on unless it is actively being detected in that state.
func _on_wander_timer_timeout() -> void:
	pass


func _on_projectile_fired(projectile: Node2D, location: Vector2, fire_angle: float):
	projectile_fired.emit(projectile, location, fire_angle)

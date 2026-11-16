@icon("res://addons/at-icons/node2d/dragon.svg")
class_name Enemy
extends CharacterBody2D

@export_category("Health")
@export var health: float = 3.0

@export_category("Movement")
@export var wander_speed: float = 50.0
@export var chase_speed: float = 150.0

@onready var player_detector := $PlayerDetector

var _state = RefCounted.new:
	set(value):
		_state = value
		if _state.has_method("on_enter"):
			_state.on_enter()

@onready var wander_timer := $WanderTimer
@onready var enemy_attack := $EnemyAttack


func _ready() -> void:
	_state = WanderState.new(self)


func _physics_process(_delta: float) -> void:
	move_and_slide()


func _on_hit(damage_amount: float) -> void:
	health -= damage_amount
	if health <= 0.0:
		queue_free()


## Godot does not see the timer being used in the wander state.
## The timer is never on unless it is actively being detected in that state.
func _on_wander_timer_timeout() -> void:
	pass

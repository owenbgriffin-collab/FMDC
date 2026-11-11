@icon("res://addons/at-icons/node2d/human.svg")
class_name Player
extends CharacterBody2D

@export_category("Movement")
@export var speed := 300.0
@export var rolling_speed := 600.0
@export var rolling_duration := 0.5

@export_category("Health")
@export var health: int = 3

var _state = LocomotionState.new(self):
	set(value):
		_state = value
		if _state.has_method("on_enter"):
			_state.on_enter()


func _physics_process(_delta: float) -> void:
	if _state.has_method("process"):
		_state.process(_delta)
	move_and_slide()


# Damage is only taken in locomotion and attacking states
func _on_hit(damage_amount: float) -> void:
	if _state.has_method("take_damage"):
		_state.take_damage(damage_amount)

@icon("res://addons/at-icons/node/keyboard.svg")
class_name InputReader
extends Node

# Advanced things, like input buffering and mixed input handling can be handled here.


func get_walk_direction() -> Vector2:
	return Input.get_vector("move_left", "move_right", "move_up", "move_down").normalized()


func get_long_range_attack_input() -> bool:
	return Input.is_action_just_pressed("long_range_attack")


func get_shotgun_attack_input() -> bool:
	return Input.is_action_just_pressed("shotgun_attack")


func get_shock_attack_input() -> bool:
	return Input.is_action_just_pressed("shock_attack")


func get_roll_input() -> bool:
	return Input.is_action_just_pressed("roll")

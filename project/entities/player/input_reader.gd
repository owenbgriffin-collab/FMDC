@icon("res://addons/at-icons/node/keyboard.svg")
class_name InputReader
extends Node

const ATTACK_BUFFER_TIME_SECONDS = 0.5
const LONG_RANGE_ATTACK := "long_range_attack"
const SHOTGUN_ATTACK := "shotgun_attack"
const SHOCK_ATTACK := "shock_attack"

# Store a single attack as a String, so only one attack can be buffered at a time.
var _attack_buffered: String
var _attack_buffer_timer := 0.0


func _process(delta: float) -> void:
	_attack_buffer_timer -= delta

	if Input.is_action_just_pressed(LONG_RANGE_ATTACK):
		_buffer_attack(LONG_RANGE_ATTACK)
	elif Input.is_action_just_pressed(SHOTGUN_ATTACK):
		_buffer_attack(SHOTGUN_ATTACK)
	elif Input.is_action_just_pressed(SHOCK_ATTACK):
		_buffer_attack(SHOCK_ATTACK)


func get_long_range_attack_input(consume := true) -> bool:
	if _is_attack_buffered(LONG_RANGE_ATTACK):
		if consume:
			_consume_attack_buffer()
		return true
	return false


func get_shotgun_attack_input(consume := true) -> bool:
	if _is_attack_buffered(SHOTGUN_ATTACK):
		if consume:
			_consume_attack_buffer()
		return true
	return false


func get_shock_attack_input(consume := true) -> bool:
	if _is_attack_buffered(SHOCK_ATTACK):
		if consume:
			_consume_attack_buffer()
		return true
	return false


func get_walk_direction() -> Vector2:
	return Input.get_vector("move_left", "move_right", "move_up", "move_down").normalized()


func _is_attack_buffered(input_string: String) -> bool:
	return _attack_buffered == input_string and _attack_buffer_timer >= 0.0


func _buffer_attack(input_string: String) -> void:
	_attack_buffered = input_string
	_attack_buffer_timer = ATTACK_BUFFER_TIME_SECONDS


func _consume_attack_buffer() -> void:
	_attack_buffer_timer = 0.0

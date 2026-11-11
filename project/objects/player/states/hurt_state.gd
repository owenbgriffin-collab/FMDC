class_name HurtState 
extends RefCounted

const _TIME_TO_WAIT: float = 0.25
const _HIT_COLOR := Color("a90000ff")
const _HEALTHY_COLOR := Color("ffffff")

var _player: CharacterBody2D


func _init(player: CharacterBody2D) -> void:
	_player = player


func on_enter():
	print(_player.health)
	_apply_hit()


func _apply_hit():
	_player.modulate = _HIT_COLOR
	_player.velocity = Vector2.ZERO
	await _player.get_tree().create_timer(_TIME_TO_WAIT).timeout
	_end_hit()


func _end_hit():
	_player.modulate = Color("ffffff")
	_player._state = LocomotionState.new(_player)

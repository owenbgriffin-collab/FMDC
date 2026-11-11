class_name HurtState 
extends RefCounted

const _TIME_TO_WAIT: float = 0.25
const _HIT_COLOR := Color("a90000ff")
const _HEALTHY_COLOR := Color("ffffff")

var _player: CharacterBody2D


func _init(player: CharacterBody2D) -> void:
	_player = player
	_start_hit()


# Main class requires this to exist.
func process(_delta: float) -> void:
	pass


func _start_hit():
	_player.health -= 1
	print(_player.health)
	if _player.health <= 0:
		_player._state = DeathState.new(_player)
		return

	_player.modulate = _HIT_COLOR
	_player.velocity = Vector2.ZERO
	_end_hit()


func _end_hit():
	await _player.get_tree().create_timer(_TIME_TO_WAIT).timeout
	_player.modulate = Color("ffffff")
	_player._state = LocomotionState.new(_player)

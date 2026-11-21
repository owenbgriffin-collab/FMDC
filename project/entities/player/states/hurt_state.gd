class_name HurtStateOutdated
extends RefCounted

const _TIME_TO_WAIT: float = 0.25
const _HIT_COLOR := Color("a90000ff")
const _HEALTHY_COLOR := Color("ffffff")

var _player: CharacterBody2D
var _hit_sound_player: AudioStreamPlayer2D


func _init(player: CharacterBody2D) -> void:
	_player = player


func on_enter():
	_player.damage_taken.emit()
	_hit_sound_player = _player.hit_sound_player
	_apply_hit()


func _apply_hit():
	_player.modulate = _HIT_COLOR
	_player.velocity = Vector2.ZERO
	_hit_sound_player.play()
	await _player.get_tree().create_timer(_TIME_TO_WAIT).timeout
	_end_hit()


func _end_hit():
	_player.modulate = Color("ffffff")
	#_player.state = LocomotionState.new(_player)

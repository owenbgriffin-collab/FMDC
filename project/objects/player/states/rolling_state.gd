class_name RollingState 
extends RefCounted

var _player: CharacterBody2D


func _init(player: CharacterBody2D) -> void:
	_player = player


func on_enter() -> void:
	print("IM ROLLING!!!!")
	_player.velocity = _player.velocity.normalized() * _player.rolling_speed
	await _player.get_tree().create_timer(_player.rolling_duration).timeout
	_player._state = LocomotionState.new(_player)

class_name AttackState 
extends RefCounted

var _player: CharacterBody2D


func _init(player: CharacterBody2D) -> void:
	_player = player


func on_enter():
	_attack()


func _attack():
	_player.player_attack.on_enter()
	# TODO figure out what should happen between attacking
	# and returning to locomotion.
	_player._state = LocomotionState.new(_player)

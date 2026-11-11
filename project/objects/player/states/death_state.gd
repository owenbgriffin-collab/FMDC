class_name DeathState 
extends RefCounted

const _DEATH_COLOR := Color("000000ff")

var _player: CharacterBody2D


func _init(player: CharacterBody2D) -> void:
	_player = player


func on_enter():
	_player.modulate = _DEATH_COLOR
	_player.velocity = Vector2.ZERO

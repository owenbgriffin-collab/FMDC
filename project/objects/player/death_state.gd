class_name DeathState 
extends RefCounted

const _DEATH_COLOR := Color("000000ff")

var _player: CharacterBody2D


func _init(player: CharacterBody2D) -> void:
	_player = player
	_player.modulate = Color("000000ff")


func process(_delta: float) -> void:
	pass

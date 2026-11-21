class_name DeathStateOutdated
extends RefCounted

const _DEATH_COLOR := Color("000000ff")

var _player: CharacterBody2D
var _death_sound_player: AudioStreamPlayer2D


func _init(player: CharacterBody2D) -> void:
	_player = player


func on_enter():
	_player.modulate = _DEATH_COLOR
	_player.velocity = Vector2.ZERO
	_death_sound_player = _player.death_sound_player
	_death_sound_player.play()

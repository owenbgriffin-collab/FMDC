@icon("res://addons/at-icons/node2d/crate.svg")
extends Node2D

const _BREAK_TIME := 0.25

@onready var _break_sound_player := $BreakSoundPlayer
@onready var _sprite = $Sprite

func _on_hit(_damage_amount: float) -> void:
	_break_sound_player.play()
	
	# Hide the sprite when the break sound is playing
	_sprite.hide()
	await get_tree().create_timer(_BREAK_TIME).timeout
	# Code for dropping loot and playing break animation goes here
	queue_free()

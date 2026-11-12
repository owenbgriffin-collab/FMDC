class_name AttackState 
extends RefCounted

var _player: CharacterBody2D


func _init(player: CharacterBody2D) -> void:
	_player = player


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

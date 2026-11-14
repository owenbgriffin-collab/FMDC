class_name ChaseState
extends RefCounted

var _enemy: CharacterBody2D


func _init(enemy: CharacterBody2D) -> void:
	_enemy = enemy

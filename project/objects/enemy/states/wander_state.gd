class_name WanderState
extends RefCounted

var _enemy: CharacterBody2D
var _wander_timer: Timer


func _init(enemy: CharacterBody2D) -> void:
	_enemy = enemy
	_wander_timer = _enemy.wander_timer
	_wander_timer.timeout.connect(_on_wander_timer_timeout)


func on_enter():
	print("entered")
	_wander_timer.start()



func _on_wander_timer_timeout():
	print("wander")

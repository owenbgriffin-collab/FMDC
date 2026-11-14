class_name WanderState
extends RefCounted

var _enemy: CharacterBody2D
var _wander_timer: Timer


func _init(enemy: CharacterBody2D) -> void:
	_enemy = enemy
	_wander_timer = _enemy.wander_timer
	_wander_timer.timeout.connect(_on_wander_timer_timeout)


func on_enter():
	_wander_timer.start()



func _on_wander_timer_timeout():
	_enemy.velocity.x = randi_range(-1, 1) * _enemy.wander_speed
	_enemy.velocity.y = randi_range(-1, 1) * _enemy.wander_speed

class_name WanderState
extends RefCounted

var _enemy: CharacterBody2D
var _wander_timer: Timer
var _enemy_attack: Node2D

func _init(enemy: CharacterBody2D) -> void:
	_enemy = enemy


func on_enter():
	print("Wandering")
	_wander_timer = _enemy.wander_timer
	_wander_timer.start()
	_wander_timer.timeout.connect(_on_wander_timer_timeout)
	_enemy_attack = _enemy.enemy_attack
	_enemy_attack.player_detected.connect(_on_player_detected)



func _on_wander_timer_timeout():
	_enemy.velocity.x = randi_range(-1, 1) * _enemy.wander_speed
	_enemy.velocity.y = randi_range(-1, 1) * _enemy.wander_speed


func _on_player_detected(_player_location: Node2D):
	_enemy._state = ChaseState.new(_enemy)

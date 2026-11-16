class_name WanderState
extends RefCounted

var _enemy: Enemy
var _movement_timer: Timer
var _player_detector : PlayerDetector


func _init(enemy: CharacterBody2D) -> void:
	_enemy = enemy


func on_enter() -> void:
	_movement_timer = _enemy.movement_timer
	if _movement_timer == null:
		return
	_movement_timer.timeout.connect(_on_movement_timer_timeout)
	_player_detector = _enemy.player_detector
	_player_detector.player_detected.connect(_on_player_detected)


func _on_movement_timer_timeout():
	_enemy.velocity.x = randi_range(-1, 1) * _enemy.wander_speed
	_enemy.velocity.y = randi_range(-1, 1) * _enemy.wander_speed


func _on_player_detected(_player_location: Node2D):
	_enemy._state = ChaseState.new(_enemy)

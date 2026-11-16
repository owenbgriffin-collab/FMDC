class_name ChaseState
extends RefCounted

var _enemy: CharacterBody2D
var _player_detector: PlayerDetector
var _movement_timer: Timer


func _init(enemy: CharacterBody2D) -> void:
	_enemy = enemy


func on_enter():
	print("Hunting")
	_player_detector = _enemy.player_detector
	_player_detector.no_player_detected.connect(_on_no_player_detected)
	
	_movement_timer = _enemy.movement_timer
	_movement_timer.timeout.connect(_on_movement_timer_timeout)


func _on_movement_timer_timeout():
	var _closest_player = _player_detector.get_nearest_player()
	var direction: Vector2 = _enemy.global_position.direction_to(_closest_player.global_position)
	_enemy.velocity = direction * _enemy.chase_speed


func _on_no_player_detected():
	_enemy.velocity.x = 0
	_enemy.velocity.y = 0
	_enemy._state = WanderState.new(_enemy)

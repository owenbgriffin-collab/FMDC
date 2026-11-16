class_name ChaseState
extends RefCounted

var _enemy: CharacterBody2D
var _player_detector: PlayerDetector


func _init(enemy: CharacterBody2D) -> void:
	_enemy = enemy


func on_enter():
	print("Hunting")
	_player_detector = _enemy.player_detector
	_player_detector.player_detected.connect(_on_player_detected)
	_player_detector.no_player_detected.connect(_on_no_player_detected)


func _on_player_detected(player: Node2D):
	var direction: Vector2 = _enemy.global_position.direction_to(player.global_position)
	_enemy.velocity = direction * _enemy.chase_speed


func _on_no_player_detected():
	_enemy.velocity.x = 0
	_enemy.velocity.y = 0
	_enemy._state = WanderState.new(_enemy)

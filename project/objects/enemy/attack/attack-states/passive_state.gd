class_name PassiveState
extends RefCounted


var _attack: Node2D
var _player_detector: Node2D


func _init(attack: Node2D) -> void:
	_attack = attack


func on_enter() -> void:
	print("entered passive state")
	_player_detector = _attack.player_detector
	_player_detector.player_detected.connect(on_player_detected)


func on_player_detected(_closest_player: Node2D) -> void:
	_attack._state = ActiveState.new(_attack)

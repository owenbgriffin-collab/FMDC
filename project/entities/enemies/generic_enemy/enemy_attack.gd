@icon("res://addons/at-icons/node2d/bow.svg")
extends Attack

@export var player_detector: PlayerDetector
@export var begin_attack_range: = 250.0

func _get_target_position() -> Vector2:
	if player_detector.get_nearest_player() == null:
		return Vector2(-1, -1)
	return player_detector.get_nearest_player().global_position


func is_in_range() -> bool:
	if player_detector.get_nearest_player() == null:
		return false
	if player_detector.get_nearest_player().global_position.distance_to\
	(player_detector.global_position) <= begin_attack_range:
		return true
	return false

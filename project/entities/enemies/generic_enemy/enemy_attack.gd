@icon("res://addons/at-icons/node2d/bow.svg")
extends Attack

@export var _player_detector: PlayerDetector


func _get_target_position() -> Vector2:
	if _player_detector.get_nearest_player() == null:
		return Vector2(-1, -1)
	return _player_detector.get_nearest_player().global_position

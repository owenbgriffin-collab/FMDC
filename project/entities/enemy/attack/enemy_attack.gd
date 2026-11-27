@icon("res://addons/at-icons/node2d/bow.svg")
extends RangedAttack

@export var _player_detector: PlayerDetector


func _get_target_position() -> Vector2:
	return _player_detector.get_nearest_player().global_position

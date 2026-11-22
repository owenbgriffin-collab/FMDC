@icon("res://addons/at-icons/node2d/bow.svg")
extends RangedAttack

@onready var _player_detector: PlayerDetector = %PlayerDetector


func _get_target_position() -> Vector2:
	return _player_detector.get_nearest_player().global_position

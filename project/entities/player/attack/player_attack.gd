class_name PlayerAttack
extends Attack


func _get_target_position() -> Vector2:
	return get_global_mouse_position()

@icon("res://addons/at-icons/node2d/heart_broken.svg")
class_name Hurtbox extends Area2D



signal on_hit_by_something(hitbox: Hitbox)


func _on_area_entered(area: Area2D) -> void:
	if area is Hitbox:
		on_hit_by_something.emit(area)
		# Inform the Hitbox that it has hit something
		area.on_hit(self)

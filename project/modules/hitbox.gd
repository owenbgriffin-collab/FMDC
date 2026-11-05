@icon("res://addons/at-icons/node2d/dagger.svg")
class_name Hitbox extends Area2D

# An Area2D that represents an area that should deal damage to Hurtboxes.

signal on_hit_something(hurtbox: Hurtbox)


func _on_area_entered(area: Area2D) -> void:
	if area is Hurtbox:
		on_hit_something.emit(area)

@icon("res://addons/at-icons/node2d/heart_broken.svg")
class_name Hurtbox
extends Area2D

# An Area2D that represents an area that can be damaged by Hitboxes.

signal on_hit_by_something(hitbox: Hitbox)


func _on_area_entered(area: Area2D) -> void:
	if area is Hitbox:
		on_hit_by_something.emit(area)

@icon("res://addons/at-icons/node2d/heart_broken.svg")
class_name Hurtbox extends Area2D

# An Area2D that represents an area that can be damaged by Hitboxes.

# To save performance,
# This area does not exist on a physics layer or get monitored at all.
# It only monitors.

signal on_hit_by_something(hitbox: Hitbox)


func _on_area_entered(area: Area2D) -> void:
	if area is Hitbox:
		on_hit_by_something.emit(area)
		# Inform the Hitbox that it has hit something
		area.on_hit(self)

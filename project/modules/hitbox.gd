@icon("res://addons/at-icons/node2d/dagger.svg")
class_name Hitbox extends Area2D

# An Area2D that represents an area that should deal damage to Hurtboxes.

# To save performance,
# This area does not monitor or read any physics layers at all.
# It only gets monitored.

signal on_hit_something(hurtbox: Hurtbox)


# Called by the Hurtbox when we hit it
func on_hit(hurtbox: Hurtbox) -> void:
	on_hit_something.emit(hurtbox)

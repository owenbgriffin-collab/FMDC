@icon("res://addons/at-icons/node2d/dagger.svg")
class_name Hitbox
extends Area2D
## Area that can cause damage to a hurtbox.

signal on_hit_something(hurtbox: Hurtbox)


func _on_area_entered(area: Area2D) -> void:
	if area is Hurtbox:
		print("Bang")
		on_hit_something.emit(area)

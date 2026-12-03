@icon("res://addons/at-icons/node2d/heart_broken.svg")
class_name Hurtbox
extends Area2D
## Detects incoming damage from a hitbox.

signal hit_by_something(damage_amount: float, source: Node)


func _on_area_entered(area: Area2D) -> void:
	if area is Hitbox:
		hit_by_something.emit(area.damage, area.source)

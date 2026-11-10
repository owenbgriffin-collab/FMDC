@icon("res://addons/at-icons/node2d/heart_broken.svg")
class_name Hurtbox
extends Area2D
## Detects incoming damage from a hitbox.

signal hit_by_something(damage_amount: float)


func _on_area_entered(area: Area2D) -> void:
	if area is Hitbox:
		var damage: Damage = area.damage
		# Damage pre-processing can go here
		# Defense, elemental affinity, damage reduction/vulnerability, etc.
		# Consider doing this in a separate function
		hit_by_something.emit(damage.amount)

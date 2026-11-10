@icon("res://addons/at-icons/node2d/dagger.svg")
class_name Hitbox
extends Area2D
## Area that can cause damage to a hurtbox.

signal hit_something()

@export var damage: Damage


func _ready() -> void:
	assert(damage, "Damage property must not be null")


func _on_area_entered(area: Area2D) -> void:
	if area is Hurtbox:
		hit_something.emit()

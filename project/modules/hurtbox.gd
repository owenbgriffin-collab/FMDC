@icon("res://addons/at-icons/node2d/heart_broken.svg")
class_name Hurtbox extends Area2D

signal on_hit_by_something


func _on_area_entered(hitbox: Area2D) -> void:
	if hitbox is Hitbox:
		on_hit_by_something.emit()
		hitbox.on_hit()

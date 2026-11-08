@icon("res://addons/at-icons/node2d/crate.svg")
extends Node2D


func _on_hurtbox_on_hit_by_something(_hitbox: Hitbox) -> void:
	print("break!")
	# Code for dropping loot and playing break animation goes here
	queue_free()

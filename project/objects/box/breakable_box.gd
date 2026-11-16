@icon("res://addons/at-icons/node2d/crate.svg")
extends Node2D


func _on_hit(_damage_amount: float) -> void:
	# Code for dropping loot and playing break animation goes here
	queue_free()

@icon("res://addons/at-icons/node2d/dagger.svg")
class_name Hitbox extends Area2D

signal on_hit_something


func on_hit() -> void:
	on_hit_something.emit()

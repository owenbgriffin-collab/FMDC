@icon("res://addons/at-icons/node2d/crate.svg")
extends Node2D

@export var fx_scene: PackedScene


func _on_hit(_damage_amount: float, _source: Node) -> void:
	var fx: Node2D = fx_scene.instantiate()
	add_sibling(fx)
	fx.global_position = global_position
	queue_free()

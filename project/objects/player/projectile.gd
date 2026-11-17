@icon("res://addons/at-icons/node2d/beaker.svg")
extends Node2D

@export var travel_speed := 5.0
@export var rotation_degrees_per_tick := 0.1

@onready var _sprite: Sprite2D = %Sprite


func _physics_process(_delta: float) -> void:
	position = position + Vector2.RIGHT.rotated(rotation) * travel_speed
	_sprite.rotation += rotation_degrees_per_tick


func _on_life_timer_timeout() -> void:
	queue_free()


func _on_hit_something() -> void:
	queue_free()


func _on_terrain_collider_body_entered(_body: Node2D) -> void:
	queue_free()

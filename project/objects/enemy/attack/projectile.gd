@icon("res://addons/at-icons/node2d/bullet.svg")
class_name EnemyAttackProjectile
extends Node2D

@export var travel_speed := 5.0


func _physics_process(_delta: float) -> void:
	position = position + Vector2.RIGHT.rotated(rotation) * travel_speed


func _on_life_timer_timeout() -> void:
	queue_free()


func _on_hit_something() -> void:
	queue_free()


func _on_terrain_collider_body_entered(_body: Node2D) -> void:
	queue_free()

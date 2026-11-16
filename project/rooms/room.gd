@icon("res://addons/at-icons/node2d/tablet.svg")
extends Node2D

@onready var enemies := $Enemies


func _ready() -> void:
	for enemy in enemies.get_children():
		enemy.projectile_fired.connect(_on_projectile_fired)


func _on_projectile_fired(projectile: Node2D, location: Vector2, fire_angle: float):
	add_child(projectile)
	projectile.global_position = location
	projectile.rotation = fire_angle

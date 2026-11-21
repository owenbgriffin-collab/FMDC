@icon("res://addons/at-icons/node2d/flintlock.svg")
extends Node2D

signal attack_finished

@export var _attack_time : float = 0.75
@export var projectile_scene: PackedScene


func _ready() -> void:
	assert(projectile_scene, "projectile_scene must not be null")


func attack():
	var fire_angle := global_position.angle_to_point(get_global_mouse_position())
	var projectile: Node2D = projectile_scene.instantiate()
	add_child(projectile)
	projectile.global_position = global_position
	projectile.rotation = fire_angle
	await get_tree().create_timer(_attack_time).timeout
	attack_finished.emit()

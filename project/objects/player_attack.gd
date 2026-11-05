@icon("res://addons/at-icons/node2d/flintlock.svg")
extends Node2D

@export var projectile_scene: PackedScene


func _ready() -> void:
	assert(projectile_scene, "projectile_scene must not be null")


func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("attack"):
		var fire_angle := global_position.angle_to_point(get_global_mouse_position())
		var projectile: Node2D = projectile_scene.instantiate()
		add_child(projectile)
		projectile.global_position = global_position
		projectile.rotation = fire_angle

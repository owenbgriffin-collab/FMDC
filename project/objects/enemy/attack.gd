@icon("res://addons/at-icons/node2d/flintlock.svg")
extends Node2D

signal player_detected(Node2D)
signal no_player_detected

@export var projectile_scene: PackedScene
@export var player_detector: PlayerDetector


func _ready() -> void:
	assert(projectile_scene, "projectile_scene must not be null")


func _on_attack_timer_timeout() -> void:
	var nearest_player := player_detector.get_nearest_player()
	if nearest_player:
		player_detected.emit(nearest_player)
		var fire_angle := global_position.angle_to_point(nearest_player.global_position)
		var projectile: Node2D = projectile_scene.instantiate()
		add_child(projectile)
		projectile.global_position = global_position
		projectile.rotation = fire_angle
	else:
		no_player_detected.emit()

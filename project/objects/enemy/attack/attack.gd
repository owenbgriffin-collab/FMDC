@icon("res://addons/at-icons/node2d/flintlock.svg")
extends Node2D

signal projectile_fired(projectile: Node2D, location: Vector2, fire_angle: float)

@export var projectile_scene: PackedScene
@export var player_detector: PlayerDetector

@onready var _shoot_sound_player: AudioStreamPlayer2D = %ShootSoundPlayer


func _ready() -> void:
	assert(projectile_scene, "projectile_scene must not be null")


func attack() -> void:
	var _nearest_player: Node2D = player_detector.get_nearest_player()
	var _fire_angle := global_position.angle_to_point \
			(_nearest_player.global_position)
	var _projectile: Node2D = projectile_scene.instantiate()
	projectile_fired.emit(_projectile, player_detector.global_position, _fire_angle)
	_shoot_sound_player.play()


func _on_projectile_fired(projectile: Node2D, location: Vector2, fire_angle: float):
	projectile_fired.emit(projectile, location, fire_angle)

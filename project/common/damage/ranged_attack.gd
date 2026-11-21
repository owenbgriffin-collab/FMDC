@icon("res://addons/at-icons/node2d/flintlock.svg")
class_name RangedAttack
extends Node2D
## Base class for all ranged attacks in the game.
## 

signal projectile_fired(projectile: Node2D)

signal attack_finished

@export var _attack_time: float = 0.75
@export var projectile_scene: PackedScene
@export var sound_effect: AudioStreamPlayer2D


func _ready() -> void:
	assert(projectile_scene, "projectile_scene must not be null")


## This function gets redefined when extended.
## PlayerAttack targets mouse click.
## EnemyAttack targets player's current position.
func _get_target_position() -> Vector2:
	return Vector2(0.0, 0.0)


func attack():
	var _target_position: Vector2 = _get_target_position()
	var _fire_angle := global_position.angle_to_point(_target_position)
	var _projectile: Node2D = projectile_scene.instantiate()
	add_child(_projectile)
	_projectile.global_position = global_position
	_projectile.rotation = _fire_angle
	projectile_fired.emit(_projectile)
	await get_tree().create_timer(_attack_time).timeout
	attack_finished.emit()

@icon("res://addons/at-icons/node2d/flintlock.svg")
class_name Attack
extends Node2D
## Base class for all ranged attacks in the game.

## Send projectile to room to be reparented.
signal projectile_fired(projectile: Node2D)

## Tell entity to switch out of AttackState
signal attack_finished

@export var _attack_time: float = 0.75
@export var attack_range : float = 100.0
@export var projectile_scene: PackedScene
@export var sound_effect: AudioStreamPlayer2D
@export var offset_angle: float = 0.0


func _ready() -> void:
	assert(projectile_scene, "projectile_scene must not be null")


## This function gets redefined when extended.
## PlayerAttack targets mouse click.
## EnemyAttack targets player's current position.
func _get_target_position() -> Vector2:
	return Vector2(0.0, 0.0)


## Connects the projectile scene,
func attack():
	var _fire_angle := global_position.angle_to_point(_get_target_position())
	var _projectile: Node2D = projectile_scene.instantiate()
	add_child(_projectile)
	_projectile.global_position = global_position
	_projectile.rotation = _fire_angle + deg_to_rad(offset_angle)
	projectile_fired.emit(_projectile)
	_wait_attack_time()


## While attacking, entities do not move.
## Singal tells entities when to move again.
func _wait_attack_time() -> void:
	await get_tree().create_timer(_attack_time).timeout
	attack_finished.emit()

@icon("res://addons/at-icons/node2d/flintlock.svg")
class_name Attack
extends Node2D
## Base class for all ranged attacks in the game.

## Tell entity to switch out of AttackState
signal attack_finished

@export var _attack_time: float = 0.75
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
	var projectile_pool = get_tree().get_first_node_in_group("projectile_pool")
	if projectile_pool:
		projectile_pool.add_child(_projectile)
	else:
		push_warning("Attack node couldn't find a Projectile Pool to parent it's Projectiles to!")
		add_sibling(_projectile)
	_projectile.global_position = global_position
	_projectile.rotation = _fire_angle + deg_to_rad(offset_angle)
	sound_effect.play()
	_wait_attack_time()


## While attacking, entities do not move.
## Singal tells entities when to move again.
func _wait_attack_time() -> void:
	await get_tree().create_timer(_attack_time).timeout
	attack_finished.emit()

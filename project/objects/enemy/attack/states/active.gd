class_name ActiveState
extends RefCounted

signal add_projectile(Node2D)

var _attack: Node2D
var _projectile_scene: PackedScene
var _player_detector: Node2D
var _attack_timer: Timer
var _nearest_player: Player


# Called when the node enters the scene tree for the first time.
func _init(attack: Node2D) -> void:
	_attack = attack
	


func on_enter() -> void:
	_projectile_scene = _attack.projectile_scene
	_player_detector = _attack.player_detector
	_attack_timer = _attack.attack_timer
	_attack_timer.attack_timer_timeout.connect(_on_attack_timer_timeout)
	_nearest_player = _player_detector.get_nearest_player()


func _on_attack_timer_timeout() -> void:
	var fire_angle := _attack.global_position.angle_to_point\
		(_nearest_player.global_position)
		
	var _projectile: Node2D = _projectile_scene.instantiate()
	add_projectile.emit(_projectile)
	_projectile.global_position = _attack.global_position
	_projectile.rotation = fire_angle

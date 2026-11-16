class_name ActiveState
extends RefCounted

signal projectile_fired(
		projectile: Node2D, 
		location: Vector2, 
		fire_angle: float)

var _attack: Node2D
var _projectile_scene: PackedScene
var _player_detector: Node2D
var _attack_timer: Timer
var _nearest_player: Node2D


func _init(attack: Node2D) -> void:
	_attack = attack


func on_enter() -> void:
	print("entered active state")
	_projectile_scene = _attack.projectile_scene
	
	_player_detector = _attack.player_detector
	_nearest_player = _player_detector.get_nearest_player()
	_player_detector.player_detected.connect(_on_new_player_detected)
	_player_detector.no_player_detected.connect(_on_no_player_detected)
	
	_attack_timer = _attack.attack_timer
	_attack_timer.timeout.connect(_on_attack_timer_timeout)
	_attack_timer.start()


func _on_attack_timer_timeout() -> void:
	_nearest_player = _player_detector.get_nearest_player()
	var fire_angle := _player_detector.global_position.angle_to_point\
		(_nearest_player.global_position)
	var _projectile: Node2D = _projectile_scene.instantiate()
	projectile_fired.emit(_projectile, _player_detector.global_position, fire_angle)
	

func _on_new_player_detected(nearest_player: Node2D) -> void:
	_nearest_player = nearest_player


func _on_no_player_detected():
	_attack._state = PassiveState.new(_attack)
	_attack_timer.stop()

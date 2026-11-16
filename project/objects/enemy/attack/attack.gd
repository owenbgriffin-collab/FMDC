@icon("res://addons/at-icons/node2d/flintlock.svg")
extends Node2D

@export var projectile_scene: PackedScene
@export var player_detector: PlayerDetector

var _state = RefCounted.new:
	set(value):
		_state = value
		if _state.has_method("on_enter"):
			_state.on_enter()
		if _state.has_signal("projectile_fired"):
			_state.projectile_fired.connect(_on_projectile_fired)

@onready var attack_timer := $AttackTimer


func _ready() -> void:
	assert(projectile_scene, "projectile_scene must not be null")
	_state = PassiveState.new(self)


func _on_projectile_fired(projectile: Node2D, location: Vector2, fire_angle: float):
	add_child(projectile)
	projectile.global_position = location
	projectile.rotation = fire_angle
	

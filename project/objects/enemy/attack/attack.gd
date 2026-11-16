@icon("res://addons/at-icons/node2d/flintlock.svg")
extends Node2D

signal attack_timer_timeout

@export var projectile_scene: PackedScene
@export var player_detector: PlayerDetector

@onready var attack_timer := $AttackTimer


func _ready() -> void:
	assert(projectile_scene, "projectile_scene must not be null")


func _on_attack_timer_timeout() -> void:
	attack_timer_timeout.emit()

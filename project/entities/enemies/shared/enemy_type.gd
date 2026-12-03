class_name EnemyType
extends Node2D

signal projectile_fired(projectile: Node2D)


func _ready() -> void:
	$Enemy/Attack._player_detector = $Enemy/PlayerDetector
	$Enemy.projectile_fired.connect(_on_projectile_fired)


func _on_projectile_fired(projectile: Node2D):
	projectile_fired.emit(projectile)

@icon("res://addons/at-icons/node2d/tablet.svg")
extends Node2D

@onready var _enemies := $Enemies
@onready var _enemy_death_player = $EnemyDeathPlayer


func _ready() -> void:
	for _enemy in _enemies.get_children():
		_enemy.projectile_fired.connect(_on_projectile_fired)
		_enemy.died.connect(_on_died)


func _on_projectile_fired(projectile: Node2D, location: Vector2, fire_angle: float):
	add_child(projectile)
	projectile.global_position = location
	projectile.rotation = fire_angle


func _on_died():
	_enemy_death_player.play()

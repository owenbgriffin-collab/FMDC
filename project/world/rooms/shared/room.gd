@icon("res://addons/at-icons/node2d/tablet.svg")
extends Node2D

@onready var _enemies: Node2D = %Enemies


func _ready() -> void:
	Sound.play_song(load("res://world/music/dungeon_theme.ogg"))
	for _enemy in _enemies.get_children():
		_enemy.projectile_fired.connect(_on_projectile_fired)


## Seperate projectile from attack.
func _on_projectile_fired(projectile: Node2D):
	projectile.reparent(self)

@icon("res://addons/at-icons/node2d/glass.svg")
extends Node2D

signal attack_finished

@export var seconds_between_shot := 0.01
@onready var _water_attack_up : Attack = %ShotgunShellUp
@onready var _water_attack_straight : Attack = %ShotgunShellStraight
@onready var _water_attack_down : Attack = %ShotgunShellDown


func _ready() -> void:
	_water_attack_down.attack_finished.connect(_on_attack_finished)


func attack():
	_water_attack_up.attack()
	await get_tree().create_timer(seconds_between_shot).timeout
	_water_attack_straight.attack()
	await get_tree().create_timer(seconds_between_shot).timeout
	_water_attack_down.attack()


func _on_attack_finished():
	attack_finished.emit()

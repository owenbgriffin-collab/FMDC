@icon("res://addons/at-icons/node2d/flintlock.svg")
extends Node2D

signal attack_finished

@onready var _water_attack_up : Attack = %ShotgunShellUp
@onready var _water_attack_straight : Attack = %ShotgunShellStraight
@onready var _water_attack_down : Attack = %ShotgunShellDown


func _ready() -> void:
	_water_attack_down.attack_finished.connect(_on_attack_finished)


func attack():
	_water_attack_up.attack()
	_water_attack_straight.attack()
	_water_attack_down.attack()


func _on_attack_finished():
	attack_finished.emit()

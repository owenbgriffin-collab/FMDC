@icon("res://addons/at-icons/node2d/human.svg")
class_name Player
extends CharacterBody2D

signal been_hit(damage_amount: float)

@export_category("Movement")
@export var speed := 300.0
@export var rolling_speed := 600.0
@export var rolling_duration := 0.5

@export_category("Health")
@export var health: int = 2
@export var health_bar: ProgressBar

var _state = RefCounted.new:
	set(value):
		_state = value
		if _state.has_method("on_enter"):
			_state.on_enter()

@onready var player_attack = $PlayerAttack
@onready var win = $Camera2D/WinScreen


## State setting moved to ready to ensure that
## been_hit is connected in starting LocomotionState.
func _ready() -> void:
	_state = LocomotionState.new(self)
	win.visible = false


func _physics_process(_delta: float) -> void:
	if _state.has_method("process"):
		_state.process(_delta)
	move_and_slide()


## Only states capible of taking damage will recognize damage.
## Roll, hurt, and death will not detect signal.
func _on_hit(damage_amount: int) -> void:
	been_hit.emit(damage_amount)
	health -= damage_amount
	if health_bar:
		health_bar.value = health
	if health <= 0:
		queue_free()

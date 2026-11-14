@icon("res://addons/at-icons/node2d/dragon.svg")
class_name Enemy
extends CharacterBody2D

@export_category("Healht")
@export var _health: float = 3.0
@export var health_bar: ProgressBar


func _ready():
	health_bar.visible = false


func _physics_process(_delta: float) -> void:
	move_and_slide()


func _on_hit(damage_amount: float) -> void:
	_health -= damage_amount
	health_bar.visible = true
	if health_bar:
		health_bar.value = _health
	if _health <= 0:
		queue_free()

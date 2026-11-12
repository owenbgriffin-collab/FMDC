@icon("res://addons/at-icons/node2d/dragon.svg")
class_name Enemy
extends CharacterBody2D

@export_category("Healht")
@export var _health: float = 3.0


func _physics_process(_delta: float) -> void:
	move_and_slide()


func _on_hit(damage_amount: float) -> void:
	_health -= damage_amount
	if _health <= 0.0:
		queue_free()

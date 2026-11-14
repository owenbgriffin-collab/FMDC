@icon("res://addons/at-icons/node2d/dragon.svg")
class_name Enemy
extends CharacterBody2D

@export_category("Health")
@export var health: float = 3.0

@export_category("Movement")
@export var wander_speed: float = 100.0
@export var chase_speed: float = 250.0



func _physics_process(_delta: float) -> void:
	move_and_slide()


func _on_hit(damage_amount: float) -> void:
	health -= damage_amount
	if health <= 0.0:
		queue_free()

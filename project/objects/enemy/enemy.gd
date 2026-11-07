@icon("res://addons/at-icons/node2d/dragon.svg")
class_name Enemy
extends CharacterBody2D

@export_category("Healht")
@export var health : int = 3


func _physics_process(_delta: float) -> void:
	move_and_slide()


func _on_hurtbox_hit(hitbox: Hitbox) -> void:
	print(self, ": i got hit by ", hitbox, "!")

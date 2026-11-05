@icon("res://addons/at-icons/node2d/dragon.svg")
extends CharacterBody2D


func _physics_process(_delta: float) -> void:
	move_and_slide()

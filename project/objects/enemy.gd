@icon("res://addons/at-icons/node2d/dragon.svg")
class_name Enemy extends CharacterBody2D

@onready var body_detector: BodyDetector = %BodyDetector


func _physics_process(_delta: float) -> void:
	if body_detector.get_nearest_body():
		print("I see a player")
	move_and_slide()

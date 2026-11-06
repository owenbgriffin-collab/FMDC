@icon("res://addons/at-icons/node2d/cat.svg")
class_name Player
extends CharacterBody2D

@export var speed := 300.0


func _physics_process(_delta: float) -> void:
	var direction := Input \
			.get_vector("move_left", "move_right", "move_up", "move_down") \
			.normalized()
	if direction:
		velocity = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.y = move_toward(velocity.y, 0, speed)

	move_and_slide()

#testing commit :3
func _on_hurtbox_hit(hitbox: Hitbox) -> void:
	print(self, ": i got hit by ", hitbox, "!")

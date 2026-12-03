@icon("res://addons/at-icons/node2d/out_of_bounds.svg")
class_name Hitbox
extends Area2D
## Area that can cause damage to a hurtbox.

signal hitbox_hit

# The thing this Hitbox belongs to, so that other nodes can tell what hit it
# (instead of only knowing the hitbox.)
@export var source: Node

@export var damage: int


func _ready() -> void:
	assert(source != null, "Source is unset. Set source to the Node this Hitbox belongs to")


func _on_area_entered(area: Area2D):
	if area is Hurtbox:
		hitbox_hit.emit()


func _on_body_entered(node: Node2D) -> void:
	if node is TileMapLayer:
		hitbox_hit.emit()

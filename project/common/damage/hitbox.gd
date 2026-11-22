@icon("res://addons/at-icons/node2d/out_of_bounds.svg")
class_name Hitbox
extends Area2D
## Area that can cause damage to a hurtbox.

signal hitbox_hit

var damage: int


func _ready() -> void:
	body_entered.connect(_on_body_entered)


# Hit functions split up to resolve warning "_on_area_entered not connected".

func _on_area_entered(area: Area2D):
	if area is Hurtbox:
		hitbox_hit.emit()


func _on_body_entered(node: Node2D) -> void:
	if node is TileMapLayer:
		hitbox_hit.emit()

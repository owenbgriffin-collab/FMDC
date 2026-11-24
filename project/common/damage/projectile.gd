@icon("res://addons/at-icons/node2d/bullet.svg")
class_name Projectile
extends Node2D

@export_category("Stats")
@export var travel_speed := 5.0
@export var damage: int = 1
@export var max_range := 500.0

@export_category("Layers")
@export_flags_2d_physics var hitbox_layer: int = 0
@export_flags_2d_physics var hitbox_mask: int = 0

var distance_traveled : float = 0

@onready var _hitbox = $Hitbox


func _ready() -> void:
	_hitbox.damage = damage
	_hitbox.collision_layer = hitbox_layer
	_hitbox.collision_mask = hitbox_mask


func _physics_process(_delta: float) -> void:
	position = position + Vector2.RIGHT.rotated(rotation) * travel_speed
	distance_traveled += travel_speed
	if distance_traveled > max_range:
		queue_free()


func _on_hitbox_hitbox_hit() -> void:
	queue_free()

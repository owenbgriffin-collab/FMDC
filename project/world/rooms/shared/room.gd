@icon("res://addons/at-icons/node2d/tablet.svg")
class_name Room extends Node2D

@export var player: Player
@export_file("*.ogg") var dungeon_theme: String

@onready var _enemies: Node2D = %Enemies


func _ready() -> void:
	Sound.play_song(load(dungeon_theme))
	for _enemy in _enemies.get_children():
		_enemy.projectile_fired.connect(_on_projectile_fired)


## Seperate projectile from attack.
func _on_projectile_fired(projectile: Node2D):
	projectile.reparent(self)


func place_player_at_room_transition_zone(room_transition_zone_id: String) -> void:
	player.global_position = _find_room_transition_zone(room_transition_zone_id) \
			.emerge_pos \
			.global_position


func _find_room_transition_zone(id: String) -> RoomTransitionZone:
	for zone: RoomTransitionZone in _get_all_children_recursively().filter(
		func(x):
			return x is RoomTransitionZone,
	):
		if zone.id == id:
			return zone
	return null


func _get_all_children_recursively(node: Node = self) -> Array:
	var all_children := []
	for child in node.get_children():
		if not child.get_children().is_empty():
			all_children.append_array(_get_all_children_recursively(child))
		all_children.append(child)
	return all_children

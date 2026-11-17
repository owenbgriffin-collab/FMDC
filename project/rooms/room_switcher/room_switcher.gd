@icon("res://addons/at-icons/node2d/arrow_right_arrow_left.svg")
class_name RoomSwitcher
extends Node2D

signal player_spawned(player: Node2D)
signal win_zone_entered

const PLAYER_DEFAULT_SPAWN_LOCATION := Vector2(-500, 500)

@export var _initial_room: RoomResource
@export var _player_scene: PackedScene

var _current_room: Node
var _current_player: Node


func _ready() -> void:
	assert(_initial_room, "initial_room must not be null")
	assert(_player_scene, "_player_scene must not be null")

	# Wait until Game connects to player_spawned signal
	switch_to_room.call_deferred(_initial_room)


func switch_to_room(
	room_resource: RoomResource,
	room_transition_zone_id_to_emerge_from: String = "",
) -> void:
	if _current_room:
		_despawn_player()
		_despawn_current_room()
		# This frees it from memory at the end of the frame, so Godot waits until then to cleanup.
		# We defer until after that to spawn the new scene that is replacing it.
		# Else, the old and new scenes might crash into one another in unexpected ways.
		await get_tree().create_timer(0).timeout
		# The above line is equivalent to call_deferred(), but for the entire rest
		# of this function call.

		# Code to play a room transition animation can go here (inside this block.)
	_spawn_new_room(room_resource)
	_spawn_player(room_transition_zone_id_to_emerge_from)


func _spawn_new_room(room_resource: RoomResource) -> void:
	if _current_room:
		push_warning("Attempted to spawn a room while one is already spawned")
		return
	var new_room: Node = load(room_resource.scene_path).instantiate()
	_current_room = new_room
	add_child(new_room)

	for zone in _get_all_room_transition_zones():
		zone.entered.connect(switch_to_room)

	if _current_room.has_node("WinArea"):
		_current_room.get_node("WinArea").entered.connect(_on_win)


func _despawn_current_room() -> void:
	if not _current_room:
		push_warning("Attempted to despawn the current room while no room is spawned")
		return
	_current_room.queue_free()


func _spawn_player(room_transition_zone_id_to_emerge_from: String = "") -> void:
	if not _current_room:
		push_warning("Attempted to spawn the player while no room is spawned")
		return
	var new_player := _player_scene.instantiate()
	_current_player = new_player
	_current_room.add_child(_current_player)
	player_spawned.emit(_current_player)
	print("New player spawned")

	if room_transition_zone_id_to_emerge_from:
		var zone := _get_first_zone_with_id(room_transition_zone_id_to_emerge_from)
		if zone:
			new_player.global_position = zone.emerge_pos.global_position
		else:
			push_warning(
				"Pointed to an ID that does not exist in the destination room: ",
				room_transition_zone_id_to_emerge_from,
			)
	else:
		new_player.global_position = PLAYER_DEFAULT_SPAWN_LOCATION


func _despawn_player() -> void:
	if not _current_player:
		push_warning("Attempted to despawn the player while it is not spawned")
		return
	_current_player.queue_free()


func _get_all_children_recursively(node: Node = self) -> Array:
	var all_children := []
	for child in node.get_children():
		if not child.get_children().is_empty():
			all_children.append_array(_get_all_children_recursively(child))
		all_children.append(child)
	return all_children


func _get_all_room_transition_zones() -> Array[RoomTransitionZone]:
	var children := _get_all_children_recursively()
	var zones := []
	for zone in children:
		if zone is RoomTransitionZone:
			zones.append(zone)
	return zones


func _get_first_zone_with_id(id: String) -> RoomTransitionZone:
	for zone: RoomTransitionZone in _get_all_room_transition_zones():
		if zone.id == id:
			return zone
	return null


func _on_win():
	win_zone_entered.emit()

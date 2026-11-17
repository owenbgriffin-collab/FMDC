class_name RoomTransitionZone extends Area2D

signal entered(room_resource: RoomResource, trigger_id: String)


@export_subgroup("Going In")
## The RoomResource for the room that this zone should lead to.
@export var _room_to_move_to: RoomResource
## The ID of the RoomTransitionZone that this zone should lead to, inside the Room.
@export_enum("north", "south", "east", "west", "a", "b", "c", "d") var _id_to_move_to: String
## The point that the player should walk toward when they enter this zone.
@export var enter_pos: Marker2D

@export_subgroup("Coming Out")
## An ID for this RoomTransitionZone. No other zones in this Room should share the same ID.
@export_enum("north", "south", "east", "west", "a", "b", "c", "d") var id: String
## The point that the player should be left at when they emerge from this zone.
@export var emerge_pos: Marker2D


func _ready() -> void:
	assert(id, "id must not be null")
	assert(_room_to_move_to, "room_to_move_to must not be null")
	assert(enter_pos, "enter_pos must not be null")
	assert(emerge_pos, "emerge_pos must not be null")

	var room_switcher := get_tree().get_first_node_in_group("room_switcher")
	if room_switcher:
		entered.connect(room_switcher.switch_to_room)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		entered.emit(_room_to_move_to, _id_to_move_to)

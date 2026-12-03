extends Node


func change_scene_to_file(path: String):
	get_tree().call_deferred("change_scene_to_file", path)


func change_scene_to_room(room_resource: RoomResource, id_to_move_to: String = ""):
	var room: Room = load(room_resource.scene_path).instantiate()
	if id_to_move_to:
		room.place_player_at_room_transition_zone(id_to_move_to)
	get_tree().call_deferred("change_scene_to_node", room)

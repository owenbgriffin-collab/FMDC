extends Node

@onready var animation_player: AnimationPlayer = %AnimationPlayer


func change_scene_to_holder(scene_holder: SceneHolder):
	animation_player.play("cover_in")
	await animation_player.animation_finished
	get_tree().call_deferred("change_scene_to_file", scene_holder.path)
	animation_player.call_deferred("play", "cover_out")


func change_scene_to_room(scene_holder: SceneHolder, id_to_move_to: String = ""):
	animation_player.play("cover_in")
	await animation_player.animation_finished
	var room: Room = load(scene_holder.path).instantiate()
	if id_to_move_to:
		room.place_player_at_room_transition_zone(id_to_move_to)
	get_tree().call_deferred("change_scene_to_node", room)
	animation_player.call_deferred("play", "cover_out")

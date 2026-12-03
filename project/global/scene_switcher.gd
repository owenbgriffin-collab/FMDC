extends Node


func change_scene_to_file(path: String):
	get_tree().call_deferred("change_scene_to_file", path)

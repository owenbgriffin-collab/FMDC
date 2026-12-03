extends ColorRect

@export var _starting_room: SceneHolder
@export var _title_screen: SceneHolder


func _ready() -> void:
	Sound.play_song(load("res://world/music/death_theme.ogg"))


func _on_retry_pressed() -> void:
	SceneSwitcher.change_scene_to_holder(_starting_room)


func _on_quit_pressed() -> void:
	SceneSwitcher.change_scene_to_room(_title_screen)

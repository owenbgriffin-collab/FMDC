extends ColorRect


func _ready() -> void:
	Sound.play_song(load("res://world/music/death_theme.ogg"))


func _on_retry_pressed() -> void:
	SceneSwitcher.change_scene_to_file("res://world/rooms/room_1/room_1.tscn")


func _on_quit_pressed() -> void:
	SceneSwitcher.change_scene_to_file("res://title/title_screen/title_screen.tscn")

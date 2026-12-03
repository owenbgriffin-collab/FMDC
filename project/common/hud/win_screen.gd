extends ColorRect


func _ready() -> void:
	Sound.play_song(load("res://world/music/victory_theme.ogg"))


func _on_quit_pressed() -> void:
	SceneSwitcher.change_scene_to_file("res://title/title_screen/title_screen.tscn")

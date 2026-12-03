extends ColorRect

@export_file("*.ogg") var victory_theme: String
@export_file("*.tscn") var title_screen: String

func _ready() -> void:
	Sound.play_song(load(victory_theme))


func _on_quit_pressed() -> void:
	SceneSwitcher.change_scene_to_file(title_screen)

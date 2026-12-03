extends ColorRect

@export_file("*.ogg") var victory_theme: String
@export var _title_screen: SceneHolder


func _ready() -> void:
	Sound.play_song(load(victory_theme))


func _on_quit_pressed() -> void:
	SceneSwitcher.change_scene_to_holder(_title_screen)

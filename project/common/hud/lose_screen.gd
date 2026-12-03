extends ColorRect

@export_file("*.ogg") var death_theme: String
@export_file("*.tscn") var room_1_scene: String
@export_file("*.tscn") var title_scene: String


func _ready() -> void:
	Sound.play_song(load(death_theme))


func _on_retry_pressed() -> void:
	SceneSwitcher.change_scene_to_file(room_1_scene)


func _on_quit_pressed() -> void:
	SceneSwitcher.change_scene_to_file(title_scene)

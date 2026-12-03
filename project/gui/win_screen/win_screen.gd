extends ColorRect

@export var victory_theme: AudioStream
@export var _title_screen: SceneHolder


func _ready() -> void:
	Sound.play_song(victory_theme)


func _on_quit_pressed() -> void:
	SceneSwitcher.change_scene_to_holder(_title_screen)

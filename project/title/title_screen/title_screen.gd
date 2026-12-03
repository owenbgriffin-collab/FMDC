extends Node2D

@export var menu_music: AudioStream
@export var start_sound: AudioStream
@export var start_sound_volume := 10.0
@export_file("*.tscn") var first_room: String
@export_file("*.tscn") var credits_scene: String


func _ready() -> void:
	Sound.play_song(menu_music)


func _on_play_button_pressed() -> void:
	SceneSwitcher.change_scene_to_file(first_room)
	Sound.play_sound(start_sound, start_sound_volume)


func _on_credits_button_pressed() -> void:
	SceneSwitcher.change_scene_to_file(credits_scene)


func _on_exit_button_pressed() -> void:
	get_tree().quit()

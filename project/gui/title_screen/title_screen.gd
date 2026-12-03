extends Node2D

@export var menu_music: AudioStream
@export var start_sound: AudioStream
@export var start_sound_volume := 10.0
@export var first_room: SceneHolder
@export var credits_scene: SceneHolder

@onready var controls := $HelpButton/ControlsWindow


func _ready() -> void:
	Sound.play_song(menu_music)
	controls.visible = false


func _on_play_button_pressed() -> void:
	SceneSwitcher.change_scene_to_holder(first_room)
	Sound.play_sound(start_sound, start_sound_volume)


func _on_credits_button_pressed() -> void:
	SceneSwitcher.change_scene_to_holder(credits_scene)


func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_help_button_pressed() -> void:
	controls.visible = true


func _on_window_close_requested() -> void:
	controls.visible = false

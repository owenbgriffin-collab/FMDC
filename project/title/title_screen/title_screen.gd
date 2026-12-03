extends Node2D


func _ready() -> void:
	Sound.play_song(load("res://world/music/dungeon_theme.ogg"))


func _on_play_button_pressed() -> void:
	SceneSwitcher.change_scene_to_file("res://world/rooms/room_1/room_1.tscn")
	Sound.play_sound(
		load("res://entities/enemies/generic_enemy/sound_effects/enemy_death.wav"),
		10.0,
	)


func _on_credits_button_pressed() -> void:
	SceneSwitcher.change_scene_to_file("res://title/credits/credits.tscn")


func _on_exit_button_pressed() -> void:
	get_tree().quit()

extends Node2D


func _on_exit_button_pressed() -> void:
	SceneSwitcher.change_scene_to_file("res://title/title_screen/title_screen.tscn")

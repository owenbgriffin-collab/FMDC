extends Node2D

@export var _title_screen: SceneHolder


func _on_exit_button_pressed() -> void:
	SceneSwitcher.change_scene_to_holder(_title_screen)

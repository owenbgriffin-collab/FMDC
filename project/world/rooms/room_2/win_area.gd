extends Area2D

@export var _win_screen: SceneHolder


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		SceneSwitcher.change_scene_to_holder(_win_screen)

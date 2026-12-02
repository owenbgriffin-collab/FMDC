extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		SceneSwitcher.change_scene_to_file("res://common/hud/win_screen.tscn")

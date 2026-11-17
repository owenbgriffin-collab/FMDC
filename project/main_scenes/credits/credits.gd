extends Node2D

signal exit_requested


func _on_exit_button_pressed() -> void:
	exit_requested.emit()

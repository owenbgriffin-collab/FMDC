extends Node2D

signal play_requested
signal credits_requested
signal exit_requested


func _on_play_button_pressed() -> void:
	play_requested.emit()


func _on_credits_button_pressed() -> void:
	credits_requested.emit()


func _on_exit_button_pressed() -> void:
	exit_requested.emit()

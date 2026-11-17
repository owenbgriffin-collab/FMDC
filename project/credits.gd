extends Node2D

signal exit_credits


func _on_exit_button_pressed() -> void:
	exit_credits.emit()

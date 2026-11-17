extends Node2D

signal play
signal credits
signal exit


func _on_play_button_pressed() -> void:
	play.emit()


func _on_credits_button_pressed() -> void:
	credits.emit()


func _on_exit_button_pressed() -> void:
	exit.emit()

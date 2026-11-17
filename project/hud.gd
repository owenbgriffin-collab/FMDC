extends Control

signal retry
signal quit

@onready var controls := $HelpWindow
@onready var lose := $LoseScreen
@onready var win_screen = $WinScreen
@onready var lose_screen = $LoseScreen


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("hud")
	controls.visible = false
	lose.visible = false


func _on_help_button_pressed() -> void:
	controls.visible = true


func _on_close_help_button_pressed() -> void:
	controls.visible = false


func show_loss():
	lose.visible = true


func show_win():
	win_screen.visible = true


func _on_quit_pressed() -> void:
	quit.emit()


func _on_retry_pressed() -> void:
	lose_screen.visible = false
	retry.emit()

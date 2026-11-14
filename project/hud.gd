extends Control

@onready var controls := $Window
@onready var lose := $LoseScreen


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("hud")
	controls.visible = false
	lose.visible = false


func _on_help_button_pressed() -> void:
	controls.visible = true


func _on_window_close_requested() -> void:
	controls.visible = false


func _show_loss():
	lose.visible = true


func _on_timer_timeout() -> void:
	_show_loss()


func _on_retry_pressed() -> void:
	get_tree().reload_current_scene()


func _on_quit_pressed() -> void:
	get_tree().quit()

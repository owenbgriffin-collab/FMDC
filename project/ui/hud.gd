extends Control

signal retry_requested
signal quit_requested

var _player: Player

@onready var _controls: ColorRect = %HelpWindow
@onready var _lose: ColorRect = %LoseScreen
@onready var _win_screen: ColorRect = %WinScreen
@onready var _lose_screen: ColorRect = %LoseScreen
@onready var _health_bar: ProgressBar = %HealthBar
@onready var _health_label: Label = %HealthLabel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("hud")
	_controls.visible = false
	_lose.visible = false


func assign_player(player: Player) -> void:
	_player = player
	player.damage_taken.connect(_on_player_health_changed)


func _on_help_button_pressed() -> void:
	_controls.visible = true


func _on_close_help_button_pressed() -> void:
	_controls.visible = false


func show_loss():
	_lose.visible = true
	_health_bar.visible = false
	_health_label.visible = false


func show_win():
	_win_screen.visible = true
	_health_bar.visible = false
	_health_label.visible = false


func _on_quit_pressed() -> void:
	quit_requested.emit()


func _on_retry_pressed() -> void:
	_lose_screen.visible = false
	retry_requested.emit()


func _on_player_health_changed() -> void:
	print(_player.health)
	_health_bar.value = _player.health

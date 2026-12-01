extends Control

signal retry_requested
signal quit_requested

var _player: Player
var _damage_tween: Tween

@onready var _controls: ColorRect = %HelpWindow
@onready var _lose: ColorRect = %LoseScreen
@onready var _win_screen: ColorRect = %WinScreen
@onready var _uibox: ColorRect = %UIBox
@onready var _lose_screen: ColorRect = %LoseScreen
@onready var _damage_bar: TextureProgressBar = %DamageBar
@onready var _health_bar: TextureProgressBar = %HealthBar


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("hud")
	_controls.visible = false
	_lose.visible = false


func assign_player(player: Player) -> void:
	_player = player
	_health_bar.value = player.health
	_damage_bar.value = player.health
	_player.player_health_changed.connect(_on_player_health_changed)


func _on_help_button_pressed() -> void:
	_controls.visible = true


func _on_close_help_button_pressed() -> void:
	_controls.visible = false


func show_loss():
	_lose.visible = true
	_health_bar.visible = false
	_damage_bar.visible = false
	_uibox.visible = false


func show_win():
	_win_screen.visible = true
	_damage_bar.visible = false
	_uibox.visible = false
	_health_bar.visible = false


func _on_quit_pressed() -> void:
	quit_requested.emit()


func _on_retry_pressed() -> void:
	_lose_screen.visible = false
	retry_requested.emit()


func _on_player_health_changed(new_health: int) -> void:
	var previous_health := _health_bar.value
	_health_bar.value = new_health

	if _damage_tween and _damage_tween.is_running():
		_damage_tween.kill()

	if new_health >= previous_health:
		_damage_bar.value = new_health
		return

	_damage_tween = create_tween()
	_damage_tween.tween_interval(0.2)
	_damage_tween.tween_property(_damage_bar, "value", new_health, 0.65).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

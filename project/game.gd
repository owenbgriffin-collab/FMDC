extends Node2D

signal quit_requested
signal retry_requested

var _player: Player

@onready var _hud: Control = %Hud


func _on_player_spawned(player: Node2D):
	_player = player
	_hud.assign_player(player)
	_player.lost.connect(_on_lost)


func _on_lost():
	_hud.show_loss()


func _on_win():
	_hud.show_win()


func _on_retry():
	retry_requested.emit()


func _on_quit():
	quit_requested.emit()

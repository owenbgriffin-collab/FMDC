extends Node2D

signal quit
signal retry

var _player: Player

@onready var room_switcher := $RoomSwitcher
@onready var hud := $HudLayer/Hud


func _ready():
	room_switcher.player_spawned.connect(_on_player_spawned)
	room_switcher.win.connect(_on_win)
	hud.quit.connect(_on_quit)
	hud.retry.connect(_on_retry)


func _on_player_spawned(player: Node2D):
	_player = player
	_player.lost.connect(_on_lost)


func _on_lost():
	hud.show_loss()


func _on_win():
	hud.show_win()


func _on_retry():
	retry.emit()


func _on_quit():
	quit.emit()

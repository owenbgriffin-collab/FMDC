extends Node2D

var _player: Player

@onready var room_switcher := $RoomSwitcher
@onready var hud := $HudLayer/Hud


func _ready():
	room_switcher.player_spawned.connect(_on_player_spawned)
	room_switcher.win.connect(_on_win)


func _on_player_spawned(player: Node2D) :
	_player = player
	_player.lost.connect(_on_lost)


func _on_lost():
	hud.show_loss()
	hud.retry.connect(_on_retry, CONNECT_ONE_SHOT)


func _on_win():
	hud.show_win()


func _on_retry():
	get_tree().reload_current_scene()

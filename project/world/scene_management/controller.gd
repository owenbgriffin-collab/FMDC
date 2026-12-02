extends Control
## Controls which part of the game should be loaded.
## Does not game mechanics or handle room switching, which is in game.

@export var game_scene: PackedScene

var _game: Node2D

@onready var _title_screen: Node2D = %TitleScreen
@onready var _credits: Node2D = %Credits
@onready var _main_theme_player: AudioStreamPlayer2D = %MainThemePlayer
@onready var _death_theme_player = %DeathThemePlayer
@onready var _win_theme_player = %WinThemePlayer


func _on_play():
	_title_screen.hide()
	_game = game_scene.instantiate()
	_game.name = "Game"
	_game.quit_requested.connect(_on_quit)
	_game.retry_requested.connect(_on_retry)
	_game.player_died.connect(_on_player_died)
	_game.player_won.connect(_on_player_won)
	add_child(_game)


func _on_player_won():
	_main_theme_player.stop()
	_win_theme_player.play()


func _on_retry():
	_win_theme_player.stop()
	_death_theme_player.stop()
	_main_theme_player.play()
	_game.queue_free()
	_on_play()


func _on_quit():
	_win_theme_player.stop()
	_death_theme_player.stop()
	_main_theme_player.play()
	_game.queue_free()
	_title_screen.show()


func _on_player_died():
	_main_theme_player.stop()
	_death_theme_player.play()

func _on_credits():
	_credits.show()
	_title_screen.hide()


func _on_exit_credits():
	_title_screen.show()
	_credits.hide()


func _on_exit():
	get_tree().quit()

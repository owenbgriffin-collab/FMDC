extends Control
## Controls which part of the game should be loaded.
## Does not game mechanics or handle room switching, which is in game.

@export var game_scene: PackedScene

var _game : Node2D

@onready var _title_screen = $TitleScreen
@onready var _credits = $Credits


func _ready() -> void:
	_title_screen.play.connect(_on_play)
	_title_screen.credits.connect(_on_credits)
	_title_screen.exit.connect(_on_exit)
	_credits.exit_credits.connect(_on_exit_credits)


func _on_play():
	_title_screen.hide()
	_game = game_scene.instantiate()
	_game.name = "Game"
	add_child(_game)
	_game.quit.connect(_on_quit)
	_game.retry.connect(_on_retry)


func _on_retry():
	_game.queue_free()
	_on_play()


func _on_quit():
	_game.queue_free()
	_title_screen.show()


func _on_credits():
	_credits.show()
	_title_screen.hide()


func _on_exit_credits():
	_title_screen.show()
	_credits.hide()


func _on_exit():
	get_tree().quit()

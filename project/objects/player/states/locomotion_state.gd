class_name LocomotionState 
extends RefCounted

var _player: CharacterBody2D


func _init(player: CharacterBody2D) -> void:
	_player = player


func process(_delta: float) -> void:
	if Input.is_action_just_pressed("roll"):
		_player._state = RollingState.new(_player)
		return
	var direction := Input \
			.get_vector("move_left", "move_right", "move_up", "move_down") \
			.normalized()
	if direction:
		_player.velocity = direction * _player.speed
	else:
		_player.velocity.x = move_toward(_player.velocity.x, 0, _player.speed)
		_player.velocity.y = move_toward(_player.velocity.y, 0, _player.speed)

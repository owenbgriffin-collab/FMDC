class_name LocomotionState 
extends RefCounted

var _player: CharacterBody2D
var _animation: AnimationPlayer


func _init(player: CharacterBody2D) -> void:
	_player = player
	_animation = _player.get_node("Sprite/AnimationPlayer")


func on_enter():
	_player.been_hit.connect(on_been_hit, CONNECT_ONE_SHOT)


func process(_delta: float) -> void:
	if Input.is_action_just_pressed("attack"):
		_player._state = AttackState.new(_player)
		return
	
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
	if _player.velocity.y > 0:
		_animation.play("walk_f")
	elif _player.velocity.y < 0:
		_animation.play("walk_b")
	elif _player.velocity.x != 0:
		_animation.play("walk_s")
		if _player.velocity.x > 0:
			_player.get_node("Sprite").flip_h = true
		elif _player.velocity.x < 0 :
			_player.get_node("Sprite").flip_h = false
	else:
		_animation.pause()
		


func on_been_hit(damage_amount: float):
	_player.health -= damage_amount
	if _player.health <= 0.0:
		_player._state = DeathState.new(_player)
	else:
		_player._state = HurtState.new(_player)

@icon("res://addons/at-icons/node2d/joypad.svg")
class_name Player
extends CharacterBody2D

@export_category("Movement")
@export var speed := 300.0
@export var rolling_speed := 600.0
@export var rolling_duration := 0.5

@export_category("Health")
@export var health: int = 3

var _state = _LocomotionState.new(self):
	set(value):
		_state = value
		if _state.has_method("on_enter"):
			_state.on_enter()


func _physics_process(_delta: float) -> void:
	if _state.has_method("process"):
		_state.process(_delta)
	move_and_slide()


# This function is called from a Signal connection and thus will execute
# regardless of the player's current state (intentional!)
func _on_hit(damage_amount: float) -> void:
	print(self, ": i just got hit for ", damage_amount, " damage!")
	# No need to handle i-frames, DoT, or damage pre-processing here,
	# since that is handled inside of the Hurtbox script.
	_state = _HurtState.new(self)


class _LocomotionState extends RefCounted:
	var _player: CharacterBody2D


	func _init(player: CharacterBody2D) -> void:
		_player = player


	func process(_delta: float) -> void:
		if Input.is_action_just_pressed("roll"):
			_player._state = _RollingState.new(_player)
			return
		var direction := Input \
				.get_vector("move_left", "move_right", "move_up", "move_down") \
				.normalized()
		if direction:
			_player.velocity = direction * _player.speed
		else:
			_player.velocity.x = move_toward(_player.velocity.x, 0, _player.speed)
			_player.velocity.y = move_toward(_player.velocity.y, 0, _player.speed)


class _RollingState extends RefCounted:
	var _player: CharacterBody2D


	func _init(player: CharacterBody2D) -> void:
		_player = player


	func on_enter() -> void:
		print("IM ROLLING!!!!")
		_player.velocity = _player.velocity.normalized() * _player.rolling_speed
		await _player.get_tree().create_timer(_player.rolling_duration).timeout
		_player._state = _LocomotionState.new(_player)


class _HurtState extends RefCounted:
	const _TIME_TO_WAIT: float = 0.25
	const _HIT_COLOR := Color("a90000ff")
	const _HEALTHY_COLOR := Color("ffffff")

	var _player: CharacterBody2D


	func _init(player: CharacterBody2D) -> void:
		_player = player
		_start_hit()


	# Main class requires this to exist.
	func process(_delta: float) -> void:
		pass


	func _start_hit():
		_player.health -= 1
		print(_player.health)
		if _player.health <= 0:
			_player._state = _DeathState.new(_player)
			return

		_player.modulate = _HIT_COLOR
		_player.velocity = Vector2.ZERO
		_end_hit()


	func _end_hit():
		await _player.get_tree().create_timer(_TIME_TO_WAIT).timeout
		_player.modulate = Color("ffffff")
		_player._state = _LocomotionState.new(_player)


class _DeathState extends RefCounted:
	const _DEATH_COLOR := Color("000000ff")

	var _player: CharacterBody2D


	func _init(player: CharacterBody2D) -> void:
		_player = player
		_player.modulate = Color("000000ff")


	func process(_delta: float) -> void:
		pass

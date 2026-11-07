@icon("res://addons/at-icons/node2d/joypad.svg")
class_name Player
extends CharacterBody2D

@export_category("Movement")
@export var speed := 300.0
@export var rolling_speed := 600.0
@export var rolling_duration := 0.5

@export_category("Health")
@export var health : int = 3

var _state = _LocomotionState.new(self)

@onready var player_hurtbox : Hurtbox = $PlayerHurtbox


func _ready() -> void:
	player_hurtbox.area_entered.connect(_on_hurtbox_hit)


func _physics_process(_delta: float) -> void:
	_state.process(_delta)
	move_and_slide()


func _on_hurtbox_hit(hitbox: Hitbox) -> void:
	# I bet there is a better way to do this.
	if _state is _HurtState or hitbox is not EnemyHitbox:
		return
	
	health -= 1
	if health == 0:
		queue_free()
	
	_state = _HurtState.new(self)


class _LocomotionState extends RefCounted:
	var _player: CharacterBody2D
	
	
	func _init(player: CharacterBody2D) -> void:
		_player = player
	
	
	func process(_delta: float) -> void:
		if Input.is_action_just_pressed("roll"):
			_player._state = _RollingState.new(_player)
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
	
	
	func process(_delta: float) -> void:
		print("IM ROLLING!!!!")


class _HurtState extends RefCounted:
	var _player: CharacterBody2D
	var _time_to_wait : float = 0.25
	
	
	func _init(player: CharacterBody2D) -> void:
		_player = player
		_player.modulate = Color("a90000ff")
		_player.velocity.x = 0.0
		_player.velocity.y = 0.0
		
		_start_hit()
		_end_hit()
	
	
	# Main class requires this to exist.
	func process(_delta: float) -> void:
		pass
	
	
	func _start_hit():
		_player.modulate = Color("a90000ff")
		_player.velocity.x = 0.0
		_player.velocity.y = 0.0
	
	
	func _end_hit():
		await _player.get_tree().create_timer(_time_to_wait).timeout
		_player.modulate = Color("ffffff")
		_player._state = _LocomotionState.new(_player)

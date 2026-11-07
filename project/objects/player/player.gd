@icon("res://addons/at-icons/node2d/joypad.svg")
class_name Player
extends CharacterBody2D

signal hitbox_hit(hitbox: Hitbox)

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
	hitbox_hit.emit(hitbox)


class _LocomotionState extends RefCounted:
	var _player: CharacterBody2D
	
	
	func _init(player: CharacterBody2D) -> void:
		_player = player
		_player.hitbox_hit.connect(_on_hitbox_hit)
	
	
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
	
	
	func _on_hitbox_hit(hitbox : Hitbox):
		if hitbox is EnemyHitbox:
			_player._state = _HurtState.new(_player)


class _RollingState extends RefCounted:
	var _player: CharacterBody2D
	
	
	func _init(player: CharacterBody2D) -> void:
		_player = player
	
	
	func process(_delta: float) -> void:
		print("IM ROLLING!!!!")


class _HurtState extends RefCounted:
	const _TIME_TO_WAIT : float = 0.25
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

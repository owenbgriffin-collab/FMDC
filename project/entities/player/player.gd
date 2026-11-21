@icon("res://addons/at-icons/node2d/human.svg")
class_name Player
extends CharacterBody2D

signal lost
signal player_health_changed(new_health: int)

const SECONDS_WAIT_AFTER_DEATH := 1.0

@export_category("Movement")
@export var speed := 300.0
@export var rolling_speed := 600.0
@export var rolling_duration := 0.5

@export_category("Stats")
@export var strength := 50
@export var health: int = 3:
	set(new_health):
		if health != new_health:
			health = new_health
			player_health_changed.emit(new_health)

var _state := State.new(self):
	set(value):
		_state = value
		if _state.has_method("on_enter"):
			_state.on_enter()

# These are used by the state objects but the analyzer
# can't tell that.
@warning_ignore("unused_private_class_variable")
@onready var _player_attack: Node2D = %PlayerAttack
@warning_ignore("unused_private_class_variable")
@onready var _hit_sound_player: AudioStreamPlayer2D = %HitSoundPlayer
@warning_ignore("unused_private_class_variable")
@onready var _death_sound_player: AudioStreamPlayer2D = %DeathSoundPlayer
@warning_ignore("unused_private_class_variable")
@onready var _input_reader : InputReader = %InputReader
@warning_ignore("unused_private_class_variable")
@onready var _sprite : Sprite2D = $Sprite
@warning_ignore("unused_private_class_variable")
@onready var _animation : AnimationPlayer = $Sprite/AnimationPlayer

## State setting moved to ready to ensure that
## been_hit is connected in starting LocomotionState.
func _ready() -> void:
	_state = LocomotionState.new(self)


func _physics_process(_delta: float) -> void:
	if _state.has_method("process"):
		_state.process(_delta)
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var body := collision.get_collider()
		if body is RigidBody2D:
			body.apply_central_impulse(-collision.get_normal() * strength)


## Only states capable of taking damage will recognize damage.
## Roll, hurt, and death will not detect signal.
func _on_hit(damage_amount: int) -> void:
	if _state.has_method("_on_hit"):
		_state._on_hit(damage_amount)
	
	if health <= 0.0:
		await get_tree().create_timer(SECONDS_WAIT_AFTER_DEATH).timeout
		lost.emit()
		queue_free() # Prevent multiple calls of lost signal


# --------------- STATES --------------- #

class State extends RefCounted:
	var _player : Player
	
	func _init(player: Player):
		_player = player
	# Delegate from _process_physics.
	# Subclasses can override this if they have custom behavior.
	func process(_delta: float) -> void:
		pass


class LocomotionState extends State:
	func process(_delta: float) -> void:
		if _player._input_reader.get_attack_input():
			_player._state = AttackingState.new(_player)
			return
		
		if _player._input_reader.get_roll_input():
			#_player.state = RollingState.new(_player)
			return
		
		var direction: Vector2 = _player._input_reader.get_walk_direction()
		if direction:
			_player.velocity = direction * _player.speed
		else:
			_player.velocity.x = move_toward(_player.velocity.x, 0, _player.speed)
			_player.velocity.y = move_toward(_player.velocity.y, 0, _player.speed)
		if _player.velocity.y > 0:
			_player._animation.play("walk_f")
		elif _player.velocity.y < 0:
			_player._animation.play("walk_b")
		elif _player.velocity.x != 0:
			_player._animation.play("walk_s")
			if _player.velocity.x > 0:
				_player._sprite.flip_h = true
			elif _player.velocity.x < 0:
				_player._sprite.flip_h = false
		else:
			_player._animation.pause()
	
	
	func _on_hit(damage_amount: int) -> void:
		_player._state = HurtState.new(_player)
		_player._state._give_damage_amount(damage_amount)


class AttackingState extends State:	
	func on_enter() -> void:
		_player.velocity.x = 0
		_player.velocity.y = 0
		_player._player_attack.on_enter()
		
		var _attack_time : float = _player._player_attack.get_attack_time()
		await _player.get_tree().create_timer(_attack_time).timeout
		_player._state = LocomotionState.new(_player)


class HurtState extends State:
	const _TIME_TO_WAIT: float = 0.25
	const _HIT_COLOR := Color("a90000ff")
	const _HEALTHY_COLOR := Color("ffffff")
	
	var _damage_amount: int
	
	
	func _give_damage_amount(damage_amount: int) -> void:
		_damage_amount = damage_amount
		_take_damage()
	
	
	func _take_damage() -> void:
		_player.health = max(_player.health - _damage_amount, 0)
		if _player.health > 0:
			_show_hit()
		else:
			_player._state = DeathState.new(_player)
	
	
	func _show_hit():
		_player.modulate = _HIT_COLOR
		_player.velocity = Vector2.ZERO
		_player._hit_sound_player.play()
		await _player.get_tree().create_timer(_TIME_TO_WAIT).timeout
		_end_hit()
	
	
	func _end_hit():
		_player.modulate = Color("ffffff")
		_player._state = LocomotionState.new(_player)


class DeathState extends State:
	const _DEATH_COLOR := Color("000000ff")
	
	func on_enter() -> void:
		_player.modulate = _DEATH_COLOR
		_player.velocity = Vector2.ZERO
		_player._death_sound_player.play()

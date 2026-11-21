@icon("res://addons/at-icons/node2d/human.svg")
class_name Player
extends CharacterBody2D

# Signals sent to HUD
signal lost
signal player_health_changed(new_health: int)

const SECONDS_WAIT_AFTER_DEATH := 1.0 # Allows player to see their death.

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

## State in state machine.
## Can be locomotion, attack, hurt, or death.
var _state := State.new(self):
	set(value):
		_state = value
		if _state.has_method("on_enter"):
			_state.on_enter()

# Vars used by state objects.
# Analyzer doesn't know that.
@warning_ignore("unused_private_class_variable")
@onready var _player_attack: Node2D = %PlayerAttack # AttackState
@warning_ignore("unused_private_class_variable")
@onready var _hit_sound_player: AudioStreamPlayer2D = %HitSoundPlayer # HurtState
@warning_ignore("unused_private_class_variable")
@onready var _death_sound_player: AudioStreamPlayer2D = %DeathSoundPlayer # DeathState
@warning_ignore("unused_private_class_variable")
# LocomotionState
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


## Sends lost signal to HUD.
func _lost() -> void:
	await get_tree().create_timer(SECONDS_WAIT_AFTER_DEATH).timeout
	lost.emit()
	queue_free() # Prevent multiple calls of lost signal


## Helper for Attack and Hurt states.
func _stop_movement() -> void:
	velocity.x = 0
	velocity.y = 0

# --------------- STATE MACHINE --------------- #

class State extends RefCounted:
	var _player : Player
	
	
	func _init(player: Player):
		_player = player


## Class that controls WASD movement.
## Up/Down same speed as Left/Right.
## Can move into Attack and Hurt states.
## Attack and Hurt link back to Locomotion when finished.
class LocomotionState extends State:
	func process(_delta: float) -> void:
		var _player_input = _player._input_reader
		
		if _player_input.get_attack_input():
			_player._state = AttackingState.new(_player)
			return
		
		if _player_input.get_roll_input():
			#_player.state = RollingState.new(_player)
			return
		
		# WASD movement
		var direction: Vector2 = _player._input_reader.get_walk_direction()
		if direction:
			_player.velocity = direction * _player.speed
		else: # No input
			_player.velocity.x = move_toward(_player.velocity.x, 0, _player.speed)
			_player.velocity.y = move_toward(_player.velocity.y, 0, _player.speed)
		
		if _player.velocity.y > 0: # [W]
			_player._animation.play("walk_f")
		elif _player.velocity.y < 0: # [S]
			_player._animation.play("walk_b")
		elif _player.velocity.x != 0: # [A] [D]
			_player._animation.play("walk_s")
			if _player.velocity.x > 0:
				_player._sprite.flip_h = true
			elif _player.velocity.x < 0:
				_player._sprite.flip_h = false
		else: # No velocity
			# Different from no input since no input
			# stop is not instantatious
			_player._animation.pause()
	
	
	func _on_hit(damage_amount: int) -> void:
		_player._state = HurtState.new(_player)
		_player._state._give_damage_amount(damage_amount)


## Calls the seperate attacking script.
## Entered from and returns to LocomotionState.
## Can go to HurtState.
class AttackingState extends State:
	func on_enter() -> void:
		_player._stop_movement()
		_player._player_attack.attack_finished.connect(_on_attack_finished)
		_player._player_attack.attack() # All attacks fire projectiles to root
	
	
	# Only applies damage, does not change attack itself.
	func _on_hit(damage_amount: int) -> void:
		_player._player_attack.attack_finished.disconnect(_on_attack_finished)
		_player._state = HurtState.new(_player)
		_player._state._give_damage_amount(damage_amount)
	
	
	func _on_attack_finished() -> void:
		_player._state = LocomotionState.new(_player)


## Takes damage and applies hit effects.
## Can be accessed by Locomotion or Attack States.
## Accesses DeathState.
## By default, returns to LocomotionState,
class HurtState extends State:
	const _HIT_COLOR := Color("a90000ff")
	const _HEALTHY_COLOR := Color("ffffff")
	const _STUN_TIME: float = 0.25
	
	var _damage_amount: int
	
	
	## Previous state gives incoming projectile damage.
	func _give_damage_amount(damage_amount: int) -> void:
		_damage_amount = damage_amount
		_take_damage()
	
	
	## Subtracts health and finds outcome of attack.
	func _take_damage() -> void:
		_player._stop_movement()
		
		# Stay >=0 to ensure HUD displays properly.
		# HUD detects changes from signal with health var.
		_player.health = max(_player.health - _damage_amount, 0)
		if _player.health > 0:
			_show_hit()
			await _player.get_tree().create_timer(_STUN_TIME).timeout
			_end_hit()
		else: # Only connection to Death state
			_player._state = DeathState.new(_player)
	
	## Visual and auditory representation of attack.
	func _show_hit():
		_player.modulate = _HIT_COLOR
		_player.velocity = Vector2.ZERO
		_player._hit_sound_player.play()
	
	
	func _end_hit():
		_player.modulate = Color("ffffff")
		_player._state = LocomotionState.new(_player)


## Zero heatlh state for player.
## Entered through Hit state.
## Cannot be left.
class DeathState extends State:
	const _DEATH_COLOR := Color("000000ff")
	const SECONDS_WAIT_AFTER_DEATH := 1.0
	
	
	func on_enter() -> void:
		_player.modulate = _DEATH_COLOR
		_player._death_sound_player.play()
		_player._lost() # Initiate end game sequence

@icon("res://addons/at-icons/node2d/human.svg")
class_name Player
extends CharacterBody2D

# Signals sent to HUD
signal player_health_changed(new_health: int)

const SECONDS_WAIT_AFTER_DEATH := 1.0 # Allows player to see their death.
@export var _lose_screen: SceneHolder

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

@export_file("*.ogg") var death_theme: String

## State in state machine.
## Can be locomotion, attack, hurt, or death.
var _state := State.new(self):
	set(value):
		_state = value
		if _state.has_method("on_enter"):
			_state.on_enter()

# Vars used by state objects.
# Analyzer doesn't know that.
@warning_ignore_start("unused_private_class_variable")
@onready var _long_range_attack: Node2D = %LongRangeAttack
@onready var _shotgun_attack: Node2D = %ShotgunAttack
@onready var _shock_attack: Node2D = %ShockAttack
@onready var _hit_sound_player: AudioStreamPlayer2D = %HitSoundPlayer
@onready var _death_sound_player: AudioStreamPlayer2D = %DeathSoundPlayer
@onready var _input_reader: InputReader = %InputReader
@onready var _sprite: Sprite2D = $Sprite
@onready var _animation: AnimationPlayer = $Sprite/AnimationPlayer
@warning_ignore_restore("unused_private_class_variable")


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
func _on_hit(damage_amount: int, _source: Node) -> void:
	if _state.has_method("_on_hit"):
		_state._on_hit(damage_amount)


func _lost() -> void:
	await get_tree().create_timer(SECONDS_WAIT_AFTER_DEATH).timeout
	SceneSwitcher.change_scene_to_holder(_lose_screen)


## Helper for Attack and Hurt states.
func _stop_movement() -> void:
	velocity.x = 0
	velocity.y = 0

# --------------- STATE MACHINE --------------- #


class State extends RefCounted:
	var _player: Player


	func _init(player: Player):
		_player = player


## Class that controls WASD movement.
## Up/Down same speed as Left/Right.
## Can move into Attack and Hurt states.
## Attack and Hurt link back to Locomotion when finished.
class LocomotionState extends State:
	func process(_delta: float) -> void:
		var _player_input = _player._input_reader

		# Attacking inputs
		if _player_input.get_long_range_attack_input():
			_player._state = AttackingState.new(_player)
			_player._state.do_attack(_player._long_range_attack)
			return
		if _player_input.get_shotgun_attack_input():
			_player._state = AttackingState.new(_player)
			_player._state.do_attack(_player._shotgun_attack)
			return
		if _player_input.get_shock_attack_input():
			_player._state = AttackingState.new(_player)
			_player._state.do_attack(_player._shock_attack)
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
		elif _player.velocity.x != 0 and _player.velocity.x > 0: # [A] [D]
			_player._animation.play("walk_r")
		elif _player.velocity.x != 0 and _player.velocity.x < 0: # [A] [D]
			_player._animation.play("walk_l")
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
	func do_attack(attack: Node2D) -> void:
		var mouse_pos: Vector2 = _player.get_global_mouse_position()
		var aim_dir: Vector2 = mouse_pos - _player.global_position
		if abs(aim_dir.x) > abs(aim_dir.y):
			if aim_dir.x > 0:
				_player._animation.play("shoot_r")
			else:
				_player._animation.play("shoot_l")
		else:
			if aim_dir.y > 0:
				_player._animation.play("shoot_f")
			else:
				_player._animation.play("shoot_b")

		_player._stop_movement()
		attack.attack_finished.connect(_on_attack_finished, CONNECT_ONE_SHOT)
		attack.attack()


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
	const SECONDS_WAIT_AFTER_DEATH := 2.5


	func on_enter() -> void:
		Sound.play_song(load("death_theme"))
		_player._animation.play("death")
		_player._death_sound_player.play()
		await _player.get_tree().create_timer(SECONDS_WAIT_AFTER_DEATH).timeout
		_player._lost() # Initiate end game sequence

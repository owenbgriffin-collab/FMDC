@icon("res://addons/at-icons/node2d/human.svg")
class_name Player
extends CharacterBody2D

@warning_ignore("unused_signal") # Used in hurt_state.gd
signal damage_taken
signal lost

const SECONDS_WAIT_AFTER_DEATH := 1.0

@export_category("Movement")
@export var speed := 300.0
@export var rolling_speed := 600.0
@export var rolling_duration := 0.5

@export_category("Health")
@export var health: int = 3

@export var strength := 50

var _state := State.new():
	set(value):
		_state = value
		if _state.has_method("on_enter"):
			_state.on_enter(self)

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
	_state = LocomotionState.new()


func _physics_process(_delta: float) -> void:
	if _state.has_method("process"):
		_state.process(self, _delta)
	move_and_slide()

	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var body := collision.get_collider()
		if body is RigidBody2D:
			body.apply_central_impulse(-collision.get_normal() * strength)


## Only states capable of taking damage will recognize damage.
## Roll, hurt, and death will not detect signal.
func _on_hit(damage_amount: int) -> void:
	if _state.has_method("on_hit"):
		_state.on_hit(damage_amount)

	if health <= 0.0:
		await get_tree().create_timer(SECONDS_WAIT_AFTER_DEATH).timeout
		lost.emit()
		queue_free() # Prevent multiple calls of lost signal


class State extends RefCounted:
	# Delegate from _process_physics.
	# Subclasses can override this if they have custom behavior.
	func process(_player: Player, _delta: float) -> void:
		pass

class LocomotionState extends State:
	func on_enter(_player: Player) -> void:
		print("Entered the grounded state")
	
	func process(player: Player, _delta: float) -> void:
		if player._input_reader.get_attack_input():
			player._state = AttackingState.new()
			return
		
		if player._input_reader.get_roll_input():
			#_player.state = RollingState.new(_player)
			return
		
		var direction: Vector2 = player._input_reader.get_walk_direction()
		if direction:
			player.velocity = direction * player.speed
		else:
			player.velocity.x = move_toward(player.velocity.x, 0, player.speed)
			player.velocity.y = move_toward(player.velocity.y, 0, player.speed)
		if player.velocity.y > 0:
			player._animation.play("walk_f")
		elif player.velocity.y < 0:
			player._animation.play("walk_b")
		elif player.velocity.x != 0:
			player._animation.play("walk_s")
			if player.velocity.x > 0:
				player._sprite.flip_h = true
			elif player.velocity.x < 0:
				player._sprite.flip_h = false
		else:
			player._animation.pause()

class AttackingState extends State:
	func on_enter(player: Player) -> void:
		player.velocity.x = 0
		player.velocity.y = 0
		player._player_attack.on_enter()
		
		var _attack_time : float = player._player_attack.get_attack_time()
		await player.get_tree().create_timer(_attack_time).timeout
		player._state = LocomotionState.new()

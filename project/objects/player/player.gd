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

var state := RefCounted.new():
	set(value):
		state = value
		if state.has_method("on_enter"):
			state.on_enter()

@onready var player_attack: Node2D = %PlayerAttack
@onready var hit_sound_player: AudioStreamPlayer2D = %HitSoundPlayer
@onready var death_sound_player: AudioStreamPlayer2D = %DeathSoundPlayer


## State setting moved to ready to ensure that
## been_hit is connected in starting LocomotionState.
func _ready() -> void:
	state = LocomotionState.new(self)


func _physics_process(_delta: float) -> void:
	if state.has_method("process"):
		state.process(_delta)
	move_and_slide()

	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var body := collision.get_collider()
		if body is RigidBody2D:
			body.apply_central_impulse(-collision.get_normal() * strength)


## Only states capable of taking damage will recognize damage.
## Roll, hurt, and death will not detect signal.
func _on_hit(damage_amount: int) -> void:
	if state.has_method("on_hit"):
		state.on_hit(damage_amount)

	if health <= 0.0:
		await get_tree().create_timer(SECONDS_WAIT_AFTER_DEATH).timeout
		lost.emit()
		queue_free() # Prevent multiple calls of lost signal

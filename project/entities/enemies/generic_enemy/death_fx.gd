extends Node2D

var _sound_finished := false
var _particles_finished := false

@onready var particle_emitter: GPUParticles2D = $ParticleEmitter


func _ready() -> void:
	particle_emitter.emitting = true


func _on_sound_finished() -> void:
	_sound_finished = true
	if _sound_finished and _particles_finished:
		queue_free()


func _on_particles_finished() -> void:
	_particles_finished = true
	if _sound_finished and _particles_finished:
		queue_free()

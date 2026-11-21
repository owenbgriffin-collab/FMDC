class_name AttackStateOutdated
extends RefCounted

@export var attack_time := 0.5 # Seconds pause after attack

var _player: CharacterBody2D


func _init(player: CharacterBody2D) -> void:
	_player = player


func on_enter():
	_attack()


func _attack():
	_player.velocity.x = 0
	_player.velocity.y = 0
	_player.player_attack.on_enter()
	await _player.get_tree().create_timer(attack_time).timeout
	#_player.state = LocomotionState.new(_player)

extends CanvasLayer

@export var _player: Player:
	set(x):
		_player = x
		if is_node_ready():
			_on_player_assigned()
		else:
			ready.connect(_on_player_assigned, CONNECT_ONE_SHOT)
var _damage_tween: Tween

@onready var _damage_bar: TextureProgressBar = %DamageBar
@onready var _health_bar: TextureProgressBar = %HealthBar


func _ready() -> void:
	visible = true


func _on_player_assigned():
	_player.player_health_changed.connect(_on_player_health_changed)
	_health_bar.value = _player.health
	_damage_bar.value = _player.health


func _on_player_health_changed(new_health: int) -> void:
	var previous_health := _health_bar.value
	_health_bar.value = new_health

	if _damage_tween and _damage_tween.is_running():
		_damage_tween.kill()

	if new_health >= previous_health:
		_damage_bar.value = new_health
		return

	_damage_tween = create_tween()
	_damage_tween.tween_interval(0.2)
	_damage_tween \
			.tween_property(_damage_bar, "value", new_health, 0.65) \
			.set_trans(Tween.TRANS_CUBIC) \
			.set_ease(Tween.EASE_OUT)

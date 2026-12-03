class_name HealthBar
extends TextureProgressBar

var current_hp: float:
	set(x):
		current_hp = x
		_on_hp_changed()
var max_hp: float:
	set(x):
		max_hp = x
		_damage_bar.max_value = max_hp
var _damage_tween: Tween

@onready var _damage_bar: TextureProgressBar = %DamageBar


func _ready() -> void:
	visible = false


func _on_hp_changed() -> void:
	if current_hp != max_hp:
		visible = true

	var previous_health := value
	value = current_hp

	if _damage_tween and _damage_tween.is_running():
		_damage_tween.kill()

	if current_hp >= previous_health:
		_damage_bar.value = current_hp
		return

	_damage_tween = create_tween()
	_damage_tween.tween_interval(0.2)
	_damage_tween \
			.tween_property(_damage_bar, "value", current_hp, 0.65) \
			.set_trans(Tween.TRANS_CUBIC) \
			.set_ease(Tween.EASE_OUT)

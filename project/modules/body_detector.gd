@icon("res://addons/at-icons/node2d/binoculars.svg")
class_name BodyDetector
extends Node2D
## Detects bodies that come within the NoticeArea,
## and remembers them until they leave the ForgetArea.

@export_flags_2d_physics var _layers_to_detect := 0

var _detected_bodies: Array[Node2D]

@onready var _notice_area: Area2D = %NoticeArea
@onready var _forget_area: Area2D = %ForgetArea


func _ready() -> void:
	if _layers_to_detect == 0:
		push_warning("BodyDetector's Layers to Detect is empty. Nothing will be detected.")
	else:
		_notice_area.collision_mask = _layers_to_detect
		_forget_area.collision_mask = _layers_to_detect


# Gets all the bodies within range.
func get_bodies() -> Array[Node2D]:
	return _detected_bodies


# Gets the list of detected bodies and returns the physically closest one.
func get_nearest_body() -> Node2D:
	var bodies := get_bodies()
	var nearest_body: Node2D
	var nearest_body_dist := -1.0

	for body in bodies:
		var body_dist = body.global_position.distance_to(global_position)
		if body_dist < nearest_body_dist or nearest_body_dist == -1.0:
			nearest_body = body
			nearest_body_dist = body_dist

	return nearest_body


func _on_body_entered_notice_area(body: Node2D) -> void:
	if body not in _detected_bodies:
		_detected_bodies.append(body)


func _on_body_exited_forget_area(body: Node2D) -> void:
	var index = _detected_bodies.find(body)
	if index != -1:
		_detected_bodies.remove_at(index)

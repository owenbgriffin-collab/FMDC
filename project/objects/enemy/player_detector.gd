@icon("res://addons/at-icons/node2d/binoculars.svg")
class_name PlayerDetector
extends Node2D
## Detects players that come within the NoticeArea,
## and remembers them until they leave the ForgetArea.

signal player_detected(Node2D)
signal player_not_detected

var _detected_players: Array[Node2D]


# Gets all the players within range.
func get_players() -> Array[Node2D]:
	return _detected_players


# Gets the list of detected players and returns the physically closest one.
func get_nearest_player() -> Node2D:
	var players := get_players()
	var nearest_player: Node2D
	var nearest_player_dist := -1.0

	for player in players:
		var player_dist := player.global_position.distance_to(global_position)
		if player_dist < nearest_player_dist or nearest_player_dist == -1.0:
			nearest_player = player
			nearest_player_dist = player_dist
	return nearest_player


func _on_player_entered_notice_area(player: Node2D) -> void:
	print(global_position.x)
	if player not in _detected_players:
		_detected_players.append(player)
	_emit_signal()


func _on_player_exited_forget_area(player: Node2D) -> void:
	var index := _detected_players.find(player)
	if index != -1:
		_detected_players.remove_at(index)
	_emit_signal()


func _emit_signal() -> void:
	var nearest_player := get_nearest_player()

	if nearest_player == null:
		player_not_detected.emit()
	else:
		player_detected.emit(nearest_player)

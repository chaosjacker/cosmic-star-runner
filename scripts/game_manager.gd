extends Node

signal game_over_signal

var is_game_over: bool = false

func game_over() -> void:
	if is_game_over:
		return
	is_game_over = true
	game_over_signal.emit()

func reset() -> void:
	is_game_over = false

extends Node

signal score_changed(value: int)

var score: int = 0

func add_score(value: int) -> void:
	score += value
	score_changed.emit(score)

func reset() -> void:
	score = 0
	score_changed.emit(score)

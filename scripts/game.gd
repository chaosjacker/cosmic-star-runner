extends Node2D

const ObstacleScript := preload("res://scripts/obstacle.gd")
const CollectibleScript := preload("res://scripts/collectible.gd")

@onready var player: CharacterBody2D = $Player
@onready var score_label: Label = $HUD/ScoreLabel
@onready var game_over_label: Label = $HUD/GameOverLabel
@onready var spawn_timer: Timer = $SpawnTimer

var rng := RandomNumberGenerator.new()

func _ready() -> void:
	rng.randomize()
	ScoreManager.reset()
	GameManager.reset()
	ScoreManager.score_changed.connect(_on_score_changed)
	GameManager.game_over_signal.connect(_on_game_over)
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	_on_score_changed(0)

func _unhandled_input(event: InputEvent) -> void:
	if GameManager.is_game_over and event.is_action_pressed("jump"):
		get_tree().reload_current_scene()

func _on_score_changed(value: int) -> void:
	score_label.text = "Score: %d" % value

func _on_game_over() -> void:
	game_over_label.visible = true
	spawn_timer.stop()
	player.set_physics_process(false)

func _on_spawn_timer_timeout() -> void:
	if rng.randf() < 0.55:
		_spawn_obstacle()
	else:
		_spawn_collectible()
	spawn_timer.wait_time = rng.randf_range(0.9, 1.6)

func _make_area(script: Script, pos: Vector2, color: Color, points: PackedVector2Array, radius: float) -> Area2D:
	var area := Area2D.new()
	area.set_script(script)
	area.position = pos
	var visual := Polygon2D.new()
	visual.polygon = points
	visual.color = color
	area.add_child(visual)
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = radius
	shape.shape = circle
	area.add_child(shape)
	area.body_entered.connect(area._on_body_entered)
	add_child(area)
	return area

func _spawn_obstacle() -> void:
	var points := PackedVector2Array([Vector2(-28, 24), Vector2(-8, -26), Vector2(24, -14), Vector2(30, 24)])
	_make_area(ObstacleScript, Vector2(player.position.x + 1450.0, 596.0), Color(0.85, 0.35, 0.25), points, 26.0)

func _spawn_collectible() -> void:
	var points := PackedVector2Array()
	for i in 10:
		var angle := -PI / 2.0 + i * PI / 5.0
		var r := 24.0 if i % 2 == 0 else 10.0
		points.append(Vector2(cos(angle), sin(angle)) * r)
	var y := rng.randf_range(430.0, 560.0)
	_make_area(CollectibleScript, Vector2(player.position.x + 1450.0, y), Color(1.0, 0.85, 0.3), points, 24.0)

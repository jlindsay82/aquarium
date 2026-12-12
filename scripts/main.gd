extends Node2D

## Entry point for the Aquarium game.
## Spawns fish and wires up the main scene.

const FishScene := preload("res://scenes/fish.tscn")
const BubbleScene := preload("res://scenes/bubble.tscn")

## Horizontal margin (px) kept clear of the tank walls when spawning.
const EDGE_MARGIN := 70.0

## Seconds between bubble spawns (randomized within this range).
const BUBBLE_INTERVAL := Vector2(0.4, 1.1)

@onready var _fish_container: Node2D = $Fish
@onready var _bubble_container: Node2D = $Bubbles


func _ready() -> void:
	print("Aquarium starting...")
	randomize()
	_spawn_initial_fish()
	_start_bubbles()


func _spawn_initial_fish() -> void:
	var tank_size := _tank_size()
	for _i in GameState.starting_fish:
		_spawn_fish(tank_size)


## Instance one fish at a random position and register it with GameState.
func _spawn_fish(tank_size: Vector2) -> void:
	var fish := FishScene.instantiate()
	fish.position = Vector2(
		randf_range(EDGE_MARGIN, tank_size.x - EDGE_MARGIN),
		randf_range(tank_size.y * 0.15, tank_size.y * 0.85)
	)
	fish.speed = randf_range(80.0, 160.0)
	fish.bounds = Vector2(EDGE_MARGIN, tank_size.x - EDGE_MARGIN)
	fish.puffed.connect(_on_fish_puffed)
	_fish_container.add_child(fish)
	GameState.fish_count += 1


## Emit a small burst of bubbles from a tapped fish's mouth.
func _on_fish_puffed(mouth_position: Vector2) -> void:
	for _i in randi_range(3, 5):
		var bubble := BubbleScene.instantiate()
		bubble.position = mouth_position + Vector2(
			randf_range(-8.0, 8.0), randf_range(-8.0, 8.0)
		)
		bubble.rise_speed = randf_range(80.0, 140.0)
		var depth := randf_range(0.4, 0.8)  # small, lively puff bubbles
		bubble.scale = Vector2(depth, depth)
		_bubble_container.add_child(bubble)
		bubble.setup(-20.0)


## Begin the recurring bubble emitter using a self-rescheduling timer.
func _start_bubbles() -> void:
	var timer := Timer.new()
	timer.one_shot = true
	timer.timeout.connect(_on_bubble_timer_timeout.bind(timer))
	add_child(timer)
	_on_bubble_timer_timeout(timer)


## Spawn one bubble, then schedule the next spawn after a random delay.
func _on_bubble_timer_timeout(timer: Timer) -> void:
	_spawn_bubble(_tank_size())
	timer.start(randf_range(BUBBLE_INTERVAL.x, BUBBLE_INTERVAL.y))


## Instance one bubble rising from a random spot along the tank floor.
func _spawn_bubble(tank_size: Vector2) -> void:
	var bubble := BubbleScene.instantiate()
	bubble.position = Vector2(
		randf_range(EDGE_MARGIN, tank_size.x - EDGE_MARGIN),
		tank_size.y + 20.0
	)
	bubble.rise_speed = randf_range(60.0, 120.0)
	var depth := randf_range(0.6, 1.2)  # smaller/slower bubbles read as deeper
	bubble.scale = Vector2(depth, depth)
	_bubble_container.add_child(bubble)
	bubble.setup(-20.0)


## The usable tank area, from the project's configured viewport size.
func _tank_size() -> Vector2:
	return Vector2(
		ProjectSettings.get_setting("display/window/size/viewport_width", 720),
		ProjectSettings.get_setting("display/window/size/viewport_height", 1280)
	)

extends Area2D

## A single fish that swims back and forth across the tank,
## bobs gently, and darts when tapped. Designed to run without
## any imported art — the body is drawn with Polygon2D nodes.

@export var speed: float = 120.0          # horizontal pixels per second
@export var bob_amplitude: float = 12.0   # vertical sway in pixels
@export var bob_speed: float = 2.0        # vertical sway frequency

var _direction: int = 1          # 1 = swimming right, -1 = swimming left
var _base_y: float = 0.0         # resting Y the fish bobs around
var _phase: float = 0.0          # accumulated time for the bob sine wave
var _dart_time: float = 0.0      # remaining seconds of a speed burst

## Horizontal limits the fish turns around at. Set by the spawner.
var bounds := Vector2(0.0, 720.0)

## Distance (px) from the fish centre to its mouth, used for bubble puffs.
const MOUTH_OFFSET := 34.0

## Emitted when the fish is tapped, carrying the global position of its mouth.
signal puffed(mouth_position: Vector2)


func _ready() -> void:
	_base_y = position.y
	_phase = randf() * TAU
	# Start facing the direction of travel.
	_apply_facing()


func _process(delta: float) -> void:
	var current_speed := speed
	if _dart_time > 0.0:
		_dart_time -= delta
		current_speed *= 2.5

	position.x += current_speed * _direction * delta

	# Turn around at the edges and keep inside the tank.
	if position.x <= bounds.x and _direction < 0:
		_direction = 1
		_apply_facing()
	elif position.x >= bounds.y and _direction > 0:
		_direction = -1
		_apply_facing()
	position.x = clampf(position.x, bounds.x, bounds.y)

	# Gentle vertical bob around the resting line.
	_phase += delta * bob_speed
	position.y = _base_y + sin(_phase) * bob_amplitude


## Flip the sprite horizontally so the fish faces where it swims.
func _apply_facing() -> void:
	scale.x = absf(scale.x) * _direction


## Called by the tank (or an input event) to make the fish dart away
## and puff a few bubbles from its mouth.
func dart() -> void:
	_dart_time = 0.6
	puffed.emit(_mouth_position())


## Global position of the fish's mouth, accounting for which way it faces.
func _mouth_position() -> Vector2:
	return global_position + Vector2(MOUTH_OFFSET * _direction, 0.0)


func _input_event(_viewport: Object, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		dart()

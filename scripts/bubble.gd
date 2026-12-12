extends Node2D

## A single bubble that drifts upward with a gentle side-to-side wobble,
## then frees itself once it leaves the top of the tank. Drawn procedurally,
## so it needs no imported art.

@export var rise_speed: float = 90.0      # upward pixels per second
@export var wobble_amplitude: float = 10.0 # horizontal sway in pixels
@export var wobble_speed: float = 3.0      # horizontal sway frequency

var _start_x: float = 0.0   # X the bubble wobbles around
var _phase: float = 0.0     # accumulated time for the wobble sine wave
var _top_limit: float = 0.0 # Y above which the bubble despawns


func _ready() -> void:
	_start_x = position.x
	_phase = randf() * TAU


## Configure how high the bubble travels before despawning.
func setup(top_limit: float) -> void:
	_top_limit = top_limit


func _process(delta: float) -> void:
	position.y -= rise_speed * delta
	_phase += delta * wobble_speed
	position.x = _start_x + sin(_phase) * wobble_amplitude

	if position.y < _top_limit:
		queue_free()

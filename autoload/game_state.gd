extends Node

## Global game state singleton.
## Registered as the "GameState" autoload (see project.godot), so it is
## reachable from any script as `GameState.<member>`.

## How many fish the tank should start with.
@export var starting_fish: int = 5

## Emitted whenever the live fish count changes.
signal fish_count_changed(count: int)

var _fish_count: int = 0


## Current number of fish in the tank.
var fish_count: int:
	get:
		return _fish_count
	set(value):
		_fish_count = maxi(value, 0)
		fish_count_changed.emit(_fish_count)

class_name Player
extends CharacterBody2D
## Reads movement input, moves the body and picks the sprite frame.

## Sprite sheet row order, clockwise starting from south.
enum Facing { S, SE, E, NE, N, NW, W, SW }

const WALK_CYCLE_FPS: float = 8.0

@export var speed: float = 80.0

var facing: Facing = Facing.S
var _walk_time: float = 0.0

@onready var _sprite: Sprite2D = $Sprite
@onready var _interactor: Interactor = $Interactor


func _physics_process(delta: float) -> void:
	# get_vector limits the length to 1, so diagonals are not faster.
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()
	_animate(direction, delta)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		_interactor.interact(self)


static func facing_from_vector(direction: Vector2, fallback: Facing) -> Facing:
	if direction.is_zero_approx():
		return fallback
	# Angle 0 is east and grows clockwise on screen; south is a quarter turn.
	var octant := roundi(direction.angle() / (PI / 4.0))
	return posmod(2 - octant, 8) as Facing


func _animate(direction: Vector2, delta: float) -> void:
	facing = facing_from_vector(direction, facing)
	var moving := get_real_velocity().length() > 1.0
	_walk_time = _walk_time + delta if moving else 0.0
	var column := (int(_walk_time * WALK_CYCLE_FPS) + 1) % 4 if moving else 0
	_sprite.frame_coords = Vector2i(column, facing)

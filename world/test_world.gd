extends Node2D
## Wires the Phase 0 test map together.

const MAP_RECT := Rect2i(-256, -192, 512, 384)

@onready var _player: Player = $Entities/Player
@onready var _hud: Hud = $Hud


func _ready() -> void:
	var camera: Camera2D = _player.get_node("Camera")
	camera.limit_left = MAP_RECT.position.x
	camera.limit_top = MAP_RECT.position.y
	camera.limit_right = MAP_RECT.end.x
	camera.limit_bottom = MAP_RECT.end.y
	camera.reset_smoothing()

	var interactor: Interactor = _player.get_node("Interactor")
	interactor.target_changed.connect(_hud.show_target)
	var monolith: Interactable = $Entities/Monolith/Use
	monolith.interacted.connect(
		func(_actor: Node) -> void: _hud.show_message("The stone hums. Something answers, far below.")
	)

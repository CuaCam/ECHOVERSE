extends SceneTree
## Headless tests: godot --headless --path . -s tests/run_tests.gd

var _failures: int = 0


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, label: String) -> void:
	print(("PASS " if ok else "FAIL ") + label)
	if not ok:
		_failures += 1


func _frames(count: int) -> void:
	for i in count:
		await physics_frame


func _hold(actions: Array[String], frames: int) -> void:
	for action in actions:
		Input.action_press(action)
	await _frames(frames)
	for action in actions:
		Input.action_release(action)
	await _frames(1)


func _run() -> void:
	root.size = Vector2i(1440, 810)  # headless starts at 64x64
	for action in ["move_up", "move_down", "move_left", "move_right", "interact"]:
		_check(InputMap.has_action(action), "input action " + action)

	var expected := {
		Vector2(0, 1): Player.Facing.S, Vector2(1, 1): Player.Facing.SE,
		Vector2(1, 0): Player.Facing.E, Vector2(1, -1): Player.Facing.NE,
		Vector2(0, -1): Player.Facing.N, Vector2(-1, -1): Player.Facing.NW,
		Vector2(-1, 0): Player.Facing.W, Vector2(-1, 1): Player.Facing.SW,
	}
	for vector: Vector2 in expected:
		var got := Player.facing_from_vector(vector.normalized(), Player.Facing.S)
		_check(got == expected[vector], "facing %s" % vector)
	_check(Player.facing_from_vector(Vector2.ZERO, Player.Facing.W) == Player.Facing.W, "facing kept when idle")

	var world: Node2D = load("res://world/test_world.tscn").instantiate()
	root.add_child(world)
	var player: Player = world.get_node("Entities/Player")
	var camera: Camera2D = player.get_node("Camera")
	var interactor: Interactor = player.get_node("Interactor")
	await _frames(5)

	var start := Vector2(-20, 40)
	player.position = start
	await _hold(["move_right"], 30)
	var straight := player.position.distance_to(start)
	player.position = start
	await _hold(["move_right", "move_down"], 30)
	var diagonal := player.position.distance_to(start)
	_check(straight > 30.0, "player moves (%.1f px)" % straight)
	_check(absf(straight - diagonal) < 2.0, "diagonal speed equals straight (%.1f)" % diagonal)

	# Wall0..2 cover x -128..-32 with their base at y = -64.
	player.position = Vector2(-80, -30)
	await _hold(["move_up"], 90)
	_check(player.position.y > -65.0 and player.position.y < -55.0, "wall blocks (y=%.1f)" % player.position.y)

	player.position = Vector2(0, -30)
	await _hold(["move_up"], 45)
	_check(player.position.y < -70.0, "doorway is open (y=%.1f)" % player.position.y)

	player.position = Vector2(230, 0)
	await _hold(["move_right"], 90)
	_check(player.position.x < 256.0, "map edge blocks (x=%.1f)" % player.position.x)

	player.position = Vector2(10, 20)
	await create_timer(1.5).timeout
	_check(camera.get_screen_center_position().distance_to(Vector2(10, 20)) < 3.0, "camera follows")

	_check(world.get_node("Entities").y_sort_enabled, "entities are Y-sorted")

	player.position = Vector2(0, 40)
	await _frames(5)
	_check(interactor.target == null, "no target when far away")
	player.position = Vector2(0, -98)
	await _frames(5)
	_check(interactor.target != null, "monolith targeted when near")
	var used := [false]
	if interactor.target != null:
		interactor.target.interacted.connect(func(_a: Node) -> void: used[0] = true)
	var press := InputEventAction.new()
	press.action = "interact"
	press.pressed = true
	Input.parse_input_event(press)
	await _frames(3)
	_check(used[0], "interact key triggers the target")

	world.queue_free()
	await process_frame
	print("FAILURES: %d" % _failures)
	quit(1 if _failures > 0 else 0)

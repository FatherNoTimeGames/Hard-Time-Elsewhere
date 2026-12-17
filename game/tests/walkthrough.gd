extends SceneTree
## Run from the repository root after project import. See docs/art-review.md.

var scene: Node3D
var player: CharacterBody3D
var failed := false


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, label: String) -> void:
	if not ok:
		failed = true
		push_error("%s at %s" % [label, player.position])


func _frames(count: int) -> void:
	for i in count:
		await physics_frame


func _axis(axis: JoyAxis, value: float) -> void:
	var event := InputEventJoypadMotion.new()
	event.device = 1
	event.axis = axis
	event.axis_value = value
	Input.parse_input_event(event)


func _button(button: JoyButton, down: bool) -> void:
	var event := InputEventJoypadButton.new()
	event.device = 1
	event.button_index = button
	event.pressed = down
	Input.parse_input_event(event)


func _tap(button: JoyButton) -> void:
	_button(button, true)
	await _frames(2)
	_button(button, false)
	await _frames(2)


func _key(key: Key, down: bool) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = key
	event.pressed = down
	Input.parse_input_event(event)


func _walk_to(target: Vector3) -> void:
	# Feed both axes through the real InputMap. Never teleport between waypoints.
	for frame in 540:
		var delta := target - player.position
		var offset := Vector2(delta.x, delta.z)
		if offset.length() < 0.17:
			break
		var stick := offset.limit_length()
		_axis(JOY_AXIS_LEFT_X, stick.x)
		_axis(JOY_AXIS_LEFT_Y, stick.y)
		await physics_frame
	_axis(JOY_AXIS_LEFT_X, 0)
	_axis(JOY_AXIS_LEFT_Y, 0)
	await _frames(12)
	_check(player.position.distance_to(target) < 0.3 and player.is_on_floor(), "Walk to %s" % target)


func _run() -> void:
	scene = load(ProjectSettings.get_setting("application/run/main_scene")).instantiate()
	root.add_child(scene)
	player = scene.get_node("Player")
	var camera: Camera3D = player.get_node("Eyes")
	var lights := scene.get_node("Lighting")
	var environment: WorldEnvironment = lights.get_node("WorldEnvironment")
	await _frames(20)
	var spawn := player.position
	_check(player.is_on_floor() and spawn.distance_to(Vector3(0, 0, 10)) < 0.02, "Entrance")
	_check(ProjectSettings.get_setting("rendering/renderer/rendering_method") == "mobile", "Mobile")
	_axis(JOY_AXIS_LEFT_X, 0.11)
	_axis(JOY_AXIS_RIGHT_X, 0.1)
	await _frames(30)
	_check(player.position.distance_to(spawn) < 0.01 and is_zero_approx(player.rotation.y), "Drift")
	_axis(JOY_AXIS_LEFT_X, 0)
	_axis(JOY_AXIS_RIGHT_X, 0.6)
	_axis(JOY_AXIS_RIGHT_Y, 0.6)
	await _frames(12)
	_check(player.rotation.y < -0.01 and camera.rotation.x < -0.01, "Right stick")
	_axis(JOY_AXIS_RIGHT_X, 0)
	_axis(JOY_AXIS_RIGHT_Y, 0)
	await _tap(JOY_BUTTON_X)
	_check(is_zero_approx(player.rotation.y) and is_zero_approx(camera.rotation.x), "Reset view")
	await _tap(JOY_BUTTON_Y)
	_check(environment.environment == lights.torchlit and lights.get_node("Torches").visible, "Torches")
	await _tap(JOY_BUTTON_START)
	_check(not scene.get_node("Overlay").visible, "Hide guide")
	_key(KEY_L, true)
	_key(KEY_H, true)
	_key(KEY_W, true)
	await _frames(20)
	_check(environment.environment == lights.neutral and scene.get_node("Overlay").visible, "Keyboard toggles")
	_check(player.position.z < spawn.z - 0.5, "Keyboard movement")
	for key in [KEY_L, KEY_H, KEY_W]:
		_key(key, false)
	await _frames(12)
	_key(KEY_R, true)
	await _frames(4)
	_key(KEY_R, false)
	_check(player.position.distance_to(spawn) < 0.03, "Keyboard reset")
	_button(JOY_BUTTON_LEFT_SHOULDER, true)
	_axis(JOY_AXIS_LEFT_Y, -1)
	await _frames(60)
	_check(spawn.z - player.position.z > 1 and spawn.z - player.position.z < 2, "Inspection speed")
	_button(JOY_BUTTON_LEFT_SHOULDER, false)
	await _frames(310)
	_axis(JOY_AXIS_LEFT_Y, 0)
	_check(player.position.z < -11.5 and player.position.z > -11.8, "Exit collision")
	await _tap(JOY_BUTTON_X)
	await _walk_to(Vector3.ZERO)
	_axis(JOY_AXIS_LEFT_X, 1)
	await _frames(96)
	_axis(JOY_AXIS_LEFT_X, 0)
	_check(player.position.x > 5.5 and player.position.x < 5.85, "Pillar collision")
	await _walk_to(Vector3(-7.5, 0, 0))
	for sign_z in [-1, 1]:
		await _walk_to(Vector3(-7.5, 1.5, 6 * sign_z))
		await _walk_to(Vector3(-7.5, 3, 10.5 * sign_z))
		await _walk_to(Vector3(7.5, 3, 10.5 * sign_z))
		await _walk_to(Vector3(7.5, 3, 0))
		_axis(JOY_AXIS_LEFT_X, -1)
		await _frames(32)
		_axis(JOY_AXIS_LEFT_X, 0)
		_check(player.position.x > 6.4 and player.position.x < 6.7 and player.position.y > 2.98, "Gallery rail")
		await _walk_to(Vector3(7.5, 3, -10.5 * sign_z))
		await _walk_to(Vector3(-7.5, 3, -10.5 * sign_z))
		await _walk_to(Vector3(-7.5, 0, 0))
	await _tap(JOY_BUTTON_X)
	_check(player.position.distance_to(spawn) < 0.03, "Controller reset")
	print("Cathedral walkthrough ", "FAILED" if failed else "PASSED")
	quit(1 if failed else 0)

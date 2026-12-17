extends CharacterBody3D

@export_group("Walking")
@export_range(0.5, 15.0, 0.1) var walk_speed := 4.5
@export_range(0.1, 1.0, 0.05) var inspection_multiplier := 0.35
@export_range(1.0, 100.0, 1.0) var acceleration := 32.0
@export_range(1.0, 1.9, 0.01) var eye_height := 1.68

@export_group("Controller")
@export_range(0.0, 0.6, 0.01) var move_deadzone := 0.18
@export_range(0.0, 0.6, 0.01) var look_deadzone := 0.15
@export_range(30.0, 360.0, 5.0) var turn_degrees_per_second := 160.0
@export_range(1.0, 3.0, 0.05) var response_exponent := 1.6
@export var invert_stick_y := false

@export_group("Mouse")
@export_range(0.01, 0.5, 0.01) var degrees_per_pixel := 0.1

@onready var camera: Camera3D = $Eyes


func _ready() -> void:
	camera.position.y = eye_height
	if not OS.has_feature("mobile"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("release_pointer"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	elif event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_look(event.screen_relative * degrees_per_pixel)


func _look(degrees: Vector2) -> void:
	rotate_y(-deg_to_rad(degrees.x))
	camera.rotation.x = clampf(camera.rotation.x - deg_to_rad(degrees.y), -1.5, 1.5)


func _physics_process(delta: float) -> void:
	var stick := Input.get_vector("look_left", "look_right", "look_up", "look_down", look_deadzone)
	if invert_stick_y:
		stick.y *= -1.0
	var strength := pow(stick.length(), response_exponent)
	_look(stick.normalized() * strength * turn_degrees_per_second * delta)

	var movement := Input.get_vector("move_left", "move_right", "move_forward", "move_back", move_deadzone)
	var speed := walk_speed
	if Input.is_action_pressed("inspect_slow"):
		speed *= inspection_multiplier
	var target := global_basis * Vector3(movement.x, 0.0, movement.y) * speed
	var horizontal := Vector2(velocity.x, velocity.z).move_toward(Vector2(target.x, target.z), acceleration * delta)
	velocity.x = horizontal.x
	velocity.z = horizontal.y
	if is_on_floor():
		velocity.y = 0.0
	else:
		velocity += get_gravity() * delta
	move_and_slide()


func place_at(marker: Node3D) -> void:
	global_transform = marker.global_transform
	velocity = Vector3.ZERO
	camera.rotation = Vector3.ZERO
	reset_physics_interpolation()

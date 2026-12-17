extends Node3D

@onready var player := $Player
@onready var spawn: Marker3D = $Cathedral/EntranceSpawn
@onready var guide: Label = $Overlay/Guide/Controls


func _ready() -> void:
	player.place_at(spawn)
	Input.joy_connection_changed.connect(_refresh_guide)
	_refresh_guide()


func _refresh_guide(_device := -1, _connected := false) -> void:
	var pad := not Input.get_connected_joypads().is_empty()
	guide.text = (
		"Sticks   Move / Look     LB   Slow     Y   Light     X   Reset     Start   Hide"
		if pad else
		"WASD   Move     Mouse   Look     Shift   Slow     L   Light     R   Reset     H   Hide"
	)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("review_reset"):
		player.place_at(spawn)
	elif event.is_action_pressed("review_light"):
		$Lighting.toggle()
	elif event.is_action_pressed("review_guide"):
		$Overlay.visible = not $Overlay.visible

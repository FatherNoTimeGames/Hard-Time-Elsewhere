extends Node3D

@export var neutral: Environment
@export var torchlit: Environment
@export var start_torchlit := false


func _ready() -> void:
	_apply(start_torchlit)


func toggle() -> void:
	_apply(not $Torches.visible)


func _apply(use_torches: bool) -> void:
	$WorldEnvironment.environment = torchlit if use_torches else neutral
	$Daylight.visible = not use_torches
	$Torches.visible = use_torches

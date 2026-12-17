class_name IotJoystickDroneXYSetRotationAnchor
extends Node

@export var _clamp_vertical_y: float = 35
@export var _clamp_horizontal_x: float = 28

@export var _rotation_anchor_vertical:Node3D
@export var _rotation_anchor_horizontal:Node3D


@export_range(-1.0, 1) var _percent_rotation_x_11: float = 0
@export_range(-1.0,1) var _percent_rotation_y_11: float = 0

@export var _inverse_rotation_x: bool = false
@export var _inverse_rotation_y: bool = false

@export var _use_process_to_debug: bool = false


func _process(delta: float) -> void:
	if _use_process_to_debug:
		set_rotation_anchor_with_x_y_11(_percent_rotation_x_11, _percent_rotation_y_11)


func set_rotation_anchor_with_x_y_11(percent_x: float, percent_y: float) -> void:
	_percent_rotation_x_11 = percent_x
	_percent_rotation_y_11 = percent_y

	var rotation_x = clamp(percent_x, -1, 1) * _clamp_horizontal_x
	var rotation_y = clamp(percent_y, -1, 1) * _clamp_vertical_y
	if _inverse_rotation_x:
		rotation_x = -rotation_x
	if _inverse_rotation_y:
		rotation_y = -rotation_y

	_rotation_anchor_horizontal.rotation_degrees = Vector3(0, 0, -rotation_x)
	_rotation_anchor_vertical.rotation_degrees = Vector3(-rotation_y, 0, 0)

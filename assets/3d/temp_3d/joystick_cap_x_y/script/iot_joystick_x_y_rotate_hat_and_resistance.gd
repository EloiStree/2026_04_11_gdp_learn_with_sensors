
class_name IotJoystickXYRotateHatAndResistance
extends Node

signal on_x_y_percent_value_changed(value_x: float, value_y: float)

@export var _resistance_anchor_x:Node3D
@export var _resistance_anchor_y:Node3D

@export var _joystick_center_anchor_x:Node3D
@export var _joystick_center_anchor_y:Node3D


@export_range(-1.0, 1.0) var _percent_value_x_11:float
@export_range(-1.0, 1.0) var _percent_value_y_11:float


@export var _resistance_left_right_local_rotation_on_z: float=65
@export var _josytick_clamp_rotation_angle: float = 45

@export var _inverse_resistance_x:bool=false
@export var _inverse_resistance_y:bool=false
@export var _inverse_joystick_x:bool=false
@export var _inverse_joystick_y:bool=false

@export var _use_update_for_debug: bool = false




func _process(delta: float) -> void:
	if _use_update_for_debug:
		_refresh_rotating_part()

func _refresh_rotating_part() -> void:

	var percent_clamped_x :float = clamp(_percent_value_x_11, -1.0, 1.0)
	var percent_clamped_y :float = clamp(_percent_value_y_11, -1.0, 1.0)

	var rotation_z = percent_clamped_x * _resistance_left_right_local_rotation_on_z
	if _resistance_anchor_x:
		_resistance_anchor_x.rotation_degrees.z =- rotation_z * ( -1 if _inverse_resistance_x else 1)


	var rotation_z_y = percent_clamped_y * _resistance_left_right_local_rotation_on_z
	if _resistance_anchor_y:
		_resistance_anchor_y.rotation_degrees.z =- rotation_z_y * ( -1 if _inverse_resistance_y else 1)

	_joystick_center_anchor_x.rotation_degrees.z =- percent_clamped_x * _josytick_clamp_rotation_angle * ( -1 if _inverse_joystick_x else 1)
	_joystick_center_anchor_y.rotation_degrees.x =- percent_clamped_y * _josytick_clamp_rotation_angle * ( -1 if _inverse_joystick_y else 1)


func notify_changed() -> void:
	on_x_y_percent_value_changed.emit(_percent_value_x_11,_percent_value_y_11)
	_refresh_rotating_part()


func set_percent_value_x_11(value_1_1: float) -> void:
	_percent_value_x_11 = value_1_1
	notify_changed()


func set_percent_value_from_byte_x(value_1_1: int) -> void:
	var byte_as_percent_1_1 = ( (float(value_1_1) / 255.0)*2.0)-1.0
	set_percent_value_x_11(byte_as_percent_1_1)

func set_percent_value_from_signed_byte_x(value_1_1: int) -> void:
	value_1_1 += 128
	set_percent_value_from_byte_x(value_1_1)


func set_percent_value_y_11(value_1_1: float) -> void:
	_percent_value_y_11 = value_1_1
	notify_changed()

func set_percent_value_from_byte_y(value_1_1: int) -> void:
	var byte_as_percent_1_1 = ( (float(value_1_1) / 255.0)*2.0)-1.0
	set_percent_value_y_11(byte_as_percent_1_1)

func set_percent_value_from_signed_byte_y(value_1_1: int) -> void:
	value_1_1 += 128
	set_percent_value_from_byte_y(value_1_1)



func set_percent_x_y_value_11(value_x_11: float, value_y_11: float) -> void:
	set_percent_value_x_11(value_x_11)
	set_percent_value_y_11(value_y_11)

func set_percent_x_y_from_byte_255(value_x_11: int, value_y_11: int) -> void:
	set_percent_value_from_byte_x(value_x_11)
	set_percent_value_from_byte_y(value_y_11)


func set_percent_x_y_from_signed_byte_127(value_x_11: int, value_y_11: int) -> void:
	set_percent_value_from_signed_byte_x(value_x_11)
	set_percent_value_from_signed_byte_y(value_y_11)

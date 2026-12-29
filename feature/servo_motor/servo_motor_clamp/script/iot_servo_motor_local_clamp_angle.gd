class_name IotServoMotorLocalClampAngle
extends Node

@export var _minus_angle: float = -90.0
@export var _plus_angle: float = 90.0

@export var _angle_percent_0_1: float = 0.0

@export var _use_tip_pivot_node: bool = true
@export var _inverse_body_rotation: bool = false
@export var _tip_pivot_node_to_rotate: Node3D
@export var _body_pivot_node_to_rotate: Node3D

@export var _rotation_axis: Vector3 = Vector3(1, 0, 0)
@export var _use_clamp_to_limits: bool = true
@export var _inverse_rotation_angle: bool = false

@export var _refresh_at_ready:bool=true

var _last_angle_set: float = 0.0


func _ready() -> void:
	if _refresh_at_ready:
		set_with_percent_0_1(_angle_percent_0_1)

func set_with_analog_1023(analog_value_0_1023: int) -> void:
	var percent_0_1 := analog_value_0_1023 / 1023.0
	set_with_percent_0_1(percent_0_1)

func set_with_analog_255(analog_value_0_255: int) -> void:
	var percent_0_1 := analog_value_0_255 / 255.0
	set_with_percent_0_1(percent_0_1)


func set_with_packed_byte_array_as_unsigned_byte_255(packed_bytes: PackedByteArray) -> void:
	if packed_bytes.size() == 0:
		return
	var analog_value_0_255 := packed_bytes[0]
	set_with_analog_255(analog_value_0_255)

func set_with_packed_byte_array_as_signed_byte_127(packed_bytes: PackedByteArray) -> void:
	if packed_bytes.size() == 0:
		return
	var analog_value_minus_127_to_127 := packed_bytes[0]-127
	set_with_signed_value(analog_value_minus_127_to_127)

func set_with_signed_value_from_a_byte_255(bytes_255: int) -> void:
	var analog_value_minus_127_to_127 := bytes_255 - 127
	set_with_signed_value(analog_value_minus_127_to_127)

func set_with_signed_value(analog_value_minus_127_to_127: int) -> void:
	var percent_0_1 := (analog_value_minus_127_to_127 + 127) / 255.0
	set_with_percent_0_1(percent_0_1)

func set_at_full_open() -> void:
	set_with_percent_0_1(1.0)

func set_at_full_close() -> void:
	set_with_percent_0_1(0.0)

func set_at_middle() -> void:
	set_with_percent_0_1(0.5)


func set_at_angle(angle: float) -> void:
	if _use_clamp_to_limits:
		angle = clamp(angle, _minus_angle, _plus_angle)
	var percent_0_1 := (angle - _minus_angle) / (_plus_angle - _minus_angle)
	set_with_percent_0_1(percent_0_1)


func set_with_percent_1_1(percent_1_to_1: float) -> void:
	var percent_0_1 := (percent_1_to_1 + 1.0) / 2.0
	set_with_percent_0_1(percent_0_1)


func set_with_percent_0_1(percent_0_1: float) -> void:
	if _use_clamp_to_limits:
		_angle_percent_0_1 = clamp(percent_0_1, 0.0, 1.0)
	else:
		_angle_percent_0_1 = percent_0_1

	var angle := lerp(_minus_angle, _plus_angle, _angle_percent_0_1)
	_last_angle_set = angle

	if _inverse_rotation_angle:
		angle = -angle
	var axis := _rotation_axis.normalized()
	var local_quaternion := Quaternion(axis, deg_to_rad(angle))
	
	if _use_tip_pivot_node:
		_body_pivot_node_to_rotate.rotation = Quaternion.IDENTITY.get_euler()
		_tip_pivot_node_to_rotate.rotation = local_quaternion.get_euler()
	else:
		_tip_pivot_node_to_rotate.rotation = Quaternion.IDENTITY.get_euler()
		var rotation := local_quaternion.get_euler()
		if _inverse_body_rotation:
			rotation = -rotation
		_body_pivot_node_to_rotate.rotation = rotation

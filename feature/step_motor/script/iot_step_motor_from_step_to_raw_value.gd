class_name IotStepMotorFromStepToRawValue
extends Node


signal on_half_step_updated(half_step: int)
signal on_half_step_changed(half_step: int)

signal on_estimated_distance_in_meter_updated(distance_in_meter	: float)
signal on_rotation_angle_updated(rotation_angle: float)
signal on_rotation_angle_changed(rotation_angle: float)

signal on_half_step_changed_no_params()

@export var _number_of_half_steps: int = 0
@export var _degree_per_half_step: float = 0.9
@export var _hat_center_node: Node3D
@export var _hat_radius_node: Node3D


@export var _use_process_refresh: bool = false


@export var _use_half_steps_clamp: bool = false
@export var _min_half_steps: int = -1000
@export var _max_half_steps: int = 1000


var _hat_radius_distance_from_nodes: float = 0.0
var _estimate_translation_distance_in_meter: float = 0.0


func _process(delta: float) -> void:
	if _use_process_refresh:
		set_number_with_half_steps(_number_of_half_steps)


func set_number_with_full_steps(full_steps: int) -> void:
	set_number_with_half_steps(full_steps * 2)

func set_number_with_half_steps_with_float(half_steps: float) -> void:
	set_number_with_half_steps(int(round(half_steps)))

func set_number_with_full_steps_with_float(full_steps: float) -> void:
	set_number_with_full_steps(int(round(full_steps)))
	

func set_number_with_half_steps(half_steps: int) -> void:
	if _use_half_steps_clamp:
		half_steps = clamp(half_steps, _min_half_steps, _max_half_steps)

	if _number_of_half_steps != half_steps:
		_number_of_half_steps = half_steps
		on_half_step_changed.emit(_number_of_half_steps)
		on_half_step_changed_no_params.emit()
	on_half_step_updated.emit(_number_of_half_steps)


	_hat_radius_distance_from_nodes = get_computed_hat_radius_distance_from_nodes()
	var angle_in_radians: float = (
		_number_of_half_steps * _degree_per_half_step * PI / 180.0
	)
	_estimate_translation_distance_in_meter = _hat_radius_distance_from_nodes * angle_in_radians
	on_estimated_distance_in_meter_updated.emit(_estimate_translation_distance_in_meter)

	var rotation_angle: float = _number_of_half_steps * _degree_per_half_step
	on_rotation_angle_updated.emit(rotation_angle)
	if rotation_angle != _number_of_half_steps * _degree_per_half_step:
		on_rotation_angle_changed.emit(rotation_angle)


func get_computed_hat_radius_distance_from_nodes() -> float:
	return _hat_radius_node.global_position.distance_to(_hat_center_node.global_position)

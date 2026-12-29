class_name IotStepMotorDistanceToNodeTranslation
extends Node


@export var _enable_script: bool = true
@export var _start_node: Node3D
@export var _direction_node: Node3D
@export var _nodes_to_move: Array[Node3D]

@export var _distance_in_meter: float = 0.0
@export var _multiplicater: float = 1.0


@export var _clamp_distance_in_meter: bool = false
@export var _min_distance_in_meter: float = 0.0
@export var _max_distance_in_meter: float = 1.0

func set_distance_in_meter(distance_in_meter: float) -> void:
	if not _enable_script:
		return
	_distance_in_meter = distance_in_meter
	if _clamp_distance_in_meter:
		_distance_in_meter = clamp(
			_distance_in_meter,
			_min_distance_in_meter,
			_max_distance_in_meter)
	
	if _start_node == null:
		return
	if _direction_node == null:
		return
	if _nodes_to_move == null or _nodes_to_move.size() == 0:
		return

	var start_position: Vector3 = _start_node.global_position

	var direction_z_unity: Vector3 = -_direction_node.global_transform.basis.z.normalized()
	
	var target_position: Vector3 = (
		start_position
		+ direction_z_unity * _distance_in_meter * _multiplicater
	)

	for node in _nodes_to_move:
		node.global_position = target_position

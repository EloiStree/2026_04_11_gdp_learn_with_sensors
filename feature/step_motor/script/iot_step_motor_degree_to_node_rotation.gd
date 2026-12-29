class_name IotStepMotorDegreeToNodeRotation
extends Node


@export var _enable_script: bool = true

@export var _nodes_to_rotate_locally: Array[Node3D]

@export var _degree: float = 0.0
@export var _multiplicater: float = 1.0

@export var _inverse_rotation: bool = false
@export var _rotation_axis: Vector3 = Vector3(0, 0, 1)





func set_degree(degree: float) -> void:
	if not _enable_script:
		return
		
	_degree = degree
	if _nodes_to_rotate_locally == null or _nodes_to_rotate_locally.size() == 0:
		return
	
	var rotation_amount: float = deg_to_rad(_degree) * _multiplicater
	if _inverse_rotation:
		rotation_amount = -rotation_amount
	for node in _nodes_to_rotate_locally:
		node.quaternion = Quaternion(_rotation_axis.normalized(), rotation_amount)

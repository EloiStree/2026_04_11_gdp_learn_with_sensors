class_name IotFlipDotSetRotationOfOneDot
extends Node



@export var _node_to_rotate_locally_on_z: Node3D
@export var _on_left_position:float = -90
@export var _on_right_position:float = 180

@export_range(0,1,0.0001) var _current_rotation_as_percent_0_1:float = 0


@export var _refresh_with_process: bool = false

func _process(_delta: float) -> void:
	if _refresh_with_process:
		refresh_rotation()

func set_rotation_with_percent(rotation: float) -> void:
	_current_rotation_as_percent_0_1 = rotation

func refresh_rotation() -> void:
	if _node_to_rotate_locally_on_z:
		var angle_degrees := lerp(
			_on_left_position,
			_on_right_position,
			_current_rotation_as_percent_0_1
		)
		_node_to_rotate_locally_on_z.quaternion = Quaternion(
			Vector3(0, 0, 1),
			deg_to_rad(angle_degrees)
		)

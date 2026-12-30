class_name IotFlipDotArrayReference
extends Node




@export var _flip_dots: Array[IotFacade3dSetFlipDot] = []
@export var _set_random_at_ready: bool = false
@export var _auto_complete_with_childrens: bool = true
@export var _childrens_parent_node: Node = null

@export var _use_timed_rotation:bool=true

func _ready() -> void:
	if _auto_complete_with_childrens and _childrens_parent_node != null:
		_flip_dots.clear()
		find_all_childrens_in_parent_recusrively(_childrens_parent_node)
	if _set_random_at_ready:
		set_random()

func find_all_childrens_in_parent_recusrively(parent: Node) -> void:
	for child in parent.get_children():
		if child is IotFacade3dSetFlipDot:
			_flip_dots.append(child)
		find_all_childrens_in_parent_recusrively(child)


func set_with_boolean_array(values: Array[bool]) -> void:
	for i in range(min(values.size(), _flip_dots.size())):
		set_with_1d_index(i, values[i])


func set_with_bits_from_packed_byte_array(values: PackedByteArray) -> void:
	for i in range(min(values.size() * 8, _flip_dots.size())):
		var byte_index = i / 8
		var bit_index = i % 8
		var bit_value = (values[byte_index] >> bit_index) & 1
		set_with_1d_index(i, bit_value == 1)


func set_with_1d_index(index: int, value: bool) -> void:
	if index < 0 or index >= _flip_dots.size():
		return
	if _use_timed_rotation:
		_flip_dots[index].rotate_as_on_or_off(value)
	else:
		_flip_dots[index].set_as_on_or_off(value)

func set_with_2d_index(x: int, y: int, value: bool, width: int) -> void:
	var index = y * width + x
	set_with_1d_index(index, value)


func set_random() -> void:
	for i in range(_flip_dots.size()):
		_flip_dots[i].rotate_as_on_or_off(	randi()%2==0)


func get_array_size() -> int:
	return _flip_dots.size()


func set_rotation_timing_in_seconds_for_all(seconds: float) -> void:
	for flip_dot in _flip_dots:
		if flip_dot != null:
			flip_dot.set_rotation_timing_in_seconds(seconds)

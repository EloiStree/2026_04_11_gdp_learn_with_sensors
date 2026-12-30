class_name IotFlipDotSetArrayReferenceWithRandomDelay
extends Node

@export var _dots: IotFlipDotArrayReference
@export var _min_micro_delay: float = 0.01
@export var _max_micro_delay: float = 0.05

@export var _with_random_order: bool = true

func wait_a_bit() -> void:
	var random_delay: float = randf_range(_min_micro_delay, _max_micro_delay)
	await get_tree().create_timer(random_delay).timeout

func set_with_bits_from_packed_byte_array(values: PackedByteArray) -> void:
	if not _with_random_order:
		for i in range(min(values.size() * 8, _dots.get_array_size())):
			var byte_index: int = i >> 3
			var bit_index: int = i & 7
			var bit_value = (values[byte_index] >> bit_index) & 1
			_dots.set_with_1d_index(i, bit_value == 1)
			await wait_a_bit()
	else:
		var indices = []
		for i in range(min(values.size() * 8, _dots.get_array_size())):
			indices.append(i)
		indices.shuffle()
		for i in indices:
			var byte_index: int = i >> 3
			var bit_index: int = i & 7
			var bit_value = (values[byte_index] >> bit_index) & 1
			_dots.set_with_1d_index(i, bit_value == 1)
			await wait_a_bit()

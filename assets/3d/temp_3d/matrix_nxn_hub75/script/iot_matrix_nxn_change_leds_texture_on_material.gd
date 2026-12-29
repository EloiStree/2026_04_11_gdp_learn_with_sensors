class_name IotMatrixNxNChangeLedsTextureOnMaterial
extends Node

func get_leds_width() -> int:
	return _leds_width

func get_leds_height() -> int:
	return _leds_height

func get_led_byte_count() -> int:
	return _led_byte_count


@export var _leds_width: int = 16
@export var _leds_height: int = 16
var _led_byte_count: int = _leds_width * _leds_height / 8

@export var _target_mesh_instance: MeshInstance3D
@export var _mesh_surface_to_affect_index: int = 0
@export var _leds_color_in_texture_on: Color = Color(1, 0, 0, 1)
@export var _leds_color_in_texture_off: Color = Color(0.1, 0, 0, 1)



@export var _packed_byte_array: PackedByteArray
@export var _set_with_random_value_at_ready: bool = false



func set_led_color_when_high(color: Color) -> void:
	_leds_color_in_texture_on = color

func set_led_color_when_low(color: Color) -> void:
	_leds_color_in_texture_off = color

func _ready() -> void:
	_led_byte_count = _leds_width * _leds_height / 8
	_byte_count_to_set_with_bit = _leds_width *_leds_height/8
	_byte_count_to_set_with_float = _leds_width *_leds_height
	_byte_count_to_set_with_rgb = _byte_count_to_set_with_float * 3
	_temporary_color_array.resize(_leds_width * _leds_height)
	_temporary_color_array.fill(_leds_color_in_texture_off)
	if _set_with_random_value_at_ready:
		var random_packed_byte_array := PackedByteArray()
		for i in range(_led_byte_count):
			random_packed_byte_array.append(randi() % 256)
		set_next_frame_with_packed_byte_array(random_packed_byte_array)
		refresh_texture_with_temporary_color_array()


func set_next_and_refresh_frame_with_packed_byte_array(packed_byte_array: PackedByteArray) -> void:
	set_next_frame_with_packed_byte_array(packed_byte_array)
	refresh_texture_with_temporary_color_array()


func set_next_frame_with_packed_byte_array(packed_byte_array: PackedByteArray) -> void:


	if packed_byte_array.size() == _byte_count_to_set_with_float:
		set_next_frame_with_packed_byte_array_from_grayscale(packed_byte_array)
	elif packed_byte_array.size() == _byte_count_to_set_with_rgb:
		set_next_frame_with_packed_byte_array_from_rgb(packed_byte_array)
	elif packed_byte_array.size() == _byte_count_to_set_with_bit:
		set_next_frame_with_packed_byte_array_from_bit_on_off(packed_byte_array)
	elif packed_byte_array.size() < _byte_count_to_set_with_bit:
		set_next_frame_with_packed_byte_array_from_bit_on_off(packed_byte_array)
	elif packed_byte_array.size() < _byte_count_to_set_with_float:
		set_next_frame_with_packed_byte_array_from_grayscale(packed_byte_array)
	else:
		set_next_frame_with_packed_byte_array_from_rgb(packed_byte_array)

var _temporary_color_array: Array = []
var _byte_count_to_set_with_bit: int = 0
var _byte_count_to_set_with_float: int = 0
var _byte_count_to_set_with_rgb: int = 0


func refresh_texture_with_temporary_color_array() -> void:
	if _target_mesh_instance == null:
		return

	var image := Image.create(
		_leds_width,
		_leds_height,
		false,
		Image.FORMAT_RGBA8
	)
	for pixel_index in range(_leds_width * _leds_height):
		var pixel_color: Color = _temporary_color_array[pixel_index]
		image.set_pixel(
			pixel_index % _leds_width,
			pixel_index / _leds_width,
			pixel_color
		)

	var material: StandardMaterial3D = _target_mesh_instance.get_active_material(_mesh_surface_to_affect_index) as StandardMaterial3D
	if material == null:
		material = StandardMaterial3D.new()
	else:
		material = material.duplicate() as StandardMaterial3D

	material.albedo_texture = ImageTexture.create_from_image(image)
	material.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	material.albedo_color= Color(1, 1, 1, 1)
	_target_mesh_instance.set_surface_override_material(_mesh_surface_to_affect_index, material)



func set_next_frame_with_packed_byte_array_from_bit_on_off(packed_byte_array: PackedByteArray) -> void:
	if packed_byte_array.size() !=_byte_count_to_set_with_bit:
		packed_byte_array = packed_byte_array.duplicate()
		packed_byte_array.resize(_byte_count_to_set_with_bit)
	for byte_index in range(_byte_count_to_set_with_bit):
		var byte: int = packed_byte_array[byte_index]
		for bit_index in range(8):
			var reversed_bit_index: int = 7 - bit_index
			var pixel_index: int = byte_index * 8 + reversed_bit_index
			if pixel_index >= _leds_width * _leds_height:
				break
			_temporary_color_array[pixel_index] = (
				_leds_color_in_texture_on if (byte & (1 << bit_index)) != 0 else _leds_color_in_texture_off
			)

func set_next_frame_with_packed_byte_array_from_grayscale(packed_byte_array: PackedByteArray) -> void:
	if packed_byte_array.size() != _byte_count_to_set_with_float:
		packed_byte_array = packed_byte_array.duplicate()
		packed_byte_array.resize(_byte_count_to_set_with_float)
	for byte_index in range(_byte_count_to_set_with_float):
		var byte: int = packed_byte_array[byte_index]
		var percent: float = byte / 255.0
		_temporary_color_array[byte_index] = _leds_color_in_texture_off.lerp(_leds_color_in_texture_on,percent)

	

func set_next_frame_with_packed_byte_array_from_rgb(packed_byte_array: PackedByteArray) -> void:
	if packed_byte_array.size() != _byte_count_to_set_with_rgb:
		packed_byte_array = packed_byte_array.duplicate()
		packed_byte_array.resize(_byte_count_to_set_with_rgb)
	for pixel_index in range(_leds_width * _leds_height):
		var byte_index: int = pixel_index * 3
		if byte_index + 2 >= packed_byte_array.size():
			break
		var r: float = packed_byte_array[byte_index] / 255.0
		var g: float = packed_byte_array[byte_index + 1] / 255.0
		var b: float = packed_byte_array[byte_index + 2] / 255.0
		_temporary_color_array[pixel_index] = Color(r, g, b, 1.0)
	




	
# 	if _target_mesh_instance == null:
# 		return

# 	var normalized_packed_byte_array := PackedByteArray()
# 	normalized_packed_byte_array.resize(_led_byte_count)
# 	normalized_packed_byte_array.fill(0)
# 	var bytes_to_copy: int = min(packed_byte_array.size(), _led_byte_count)
# 	for byte_index in range(bytes_to_copy):
# 		normalized_packed_byte_array[byte_index] = packed_byte_array[byte_index]
# 	_packed_byte_array = normalized_packed_byte_array

# 	var image := Image.create(
# 		_leds_width,
# 		_leds_height,
# 		false,
# 		Image.FORMAT_RGBA8
# 	)
# 	for pixel_index in range(_leds_width * _leds_height):
# 		var byte_index: int = pixel_index / 8
# 		var bit_index: int = pixel_index % 8
# 		var is_led_on: bool = (normalized_packed_byte_array[byte_index] & (1 << bit_index)) != 0
# 		var pixel_color: Color = (
# 			_leds_color_in_texture_on if is_led_on else _leds_color_in_texture_off
# 		)
# 		image.set_pixel(
# 			pixel_index % _leds_width,
# 			pixel_index / _leds_width,
# 			pixel_color
# 		)

# 	var material: StandardMaterial3D = _target_mesh_instance.get_active_material(_mesh_surface_to_affect_index) as StandardMaterial3D
# 	if material == null:
# 		material = StandardMaterial3D.new()
# 	else:
# 		material = material.duplicate() as StandardMaterial3D

# 	material.albedo_texture = ImageTexture.create_from_image(image)
# 	material.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
# 	material.albedo_color= Color(1, 1, 1, 1)
# 	_target_mesh_instance.set_surface_override_material(_mesh_surface_to_affect_index, material)
	

func set_from_text_image(text_image: String) -> void:
	text_image = remove_from_text_any_other_char_that_is_not_01(text_image)
	var packed_byte_array := PackedByteArray()
	for i in range(_leds_height):
		var byte: int = 0
		for j in range(_leds_width):
			var bit_index: int = j
			if text_image[i * _leds_width + j] == "1":
				byte |= 1 << bit_index
		packed_byte_array.append(byte)
	set_next_frame_with_packed_byte_array_from_bit_on_off(packed_byte_array)


func remove_from_text_any_other_char_that_is_not_01(text_image: String) -> String:
	var result := ""
	for char in text_image:
		if char == "0" or char == "1":
			result += char
	return result

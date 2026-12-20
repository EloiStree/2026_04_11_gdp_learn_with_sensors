class_name IotMatrix16x16ChangeLedsTextureOnMaterial
extends Node

const LEDS_TEXTURE_SIZE_WIDTH: int = 16
const LEDS_TEXTURE_SIZE_HEIGHT: int = 16
const LEDS_BYTE_COUNT: int = LEDS_TEXTURE_SIZE_WIDTH * LEDS_TEXTURE_SIZE_HEIGHT / 8


@export var _target_mesh_instance: MeshInstance3D
@export var _leds_color_in_texture_on: Color = Color(1, 0, 0, 1)
@export var _leds_color_in_texture_off: Color = Color(0.1, 0, 0, 1)



@export var _packed_byte_array: PackedByteArray
@export var _set_with_random_value_at_ready: bool = false

func _ready() -> void:
	if _set_with_random_value_at_ready:
		var random_packed_byte_array := PackedByteArray()
		for i in range(LEDS_BYTE_COUNT):
			random_packed_byte_array.append(randi() % 256)
		set_texture_with_packed_byte_array(random_packed_byte_array)


func set_texture_with_packed_byte_array(packed_byte_array: PackedByteArray) -> void:
	if _target_mesh_instance == null:
		return

	var normalized_packed_byte_array := PackedByteArray()
	normalized_packed_byte_array.resize(LEDS_BYTE_COUNT)
	normalized_packed_byte_array.fill(0)
	var bytes_to_copy: int = min(packed_byte_array.size(), LEDS_BYTE_COUNT)
	for byte_index in range(bytes_to_copy):
		normalized_packed_byte_array[byte_index] = packed_byte_array[byte_index]
	_packed_byte_array = normalized_packed_byte_array

	var image := Image.create(
		LEDS_TEXTURE_SIZE_WIDTH,
		LEDS_TEXTURE_SIZE_HEIGHT,
		false,
		Image.FORMAT_RGBA8
	)
	for pixel_index in range(LEDS_TEXTURE_SIZE_WIDTH * LEDS_TEXTURE_SIZE_HEIGHT):
		var byte_index: int = pixel_index / 8
		var bit_index: int = pixel_index % 8
		var is_led_on: bool = (normalized_packed_byte_array[byte_index] & (1 << bit_index)) != 0
		var pixel_color: Color = (
			_leds_color_in_texture_on if is_led_on else _leds_color_in_texture_off
		)
		image.set_pixel(
			pixel_index % LEDS_TEXTURE_SIZE_WIDTH,
			pixel_index / LEDS_TEXTURE_SIZE_WIDTH,
			pixel_color
		)

	var material: StandardMaterial3D = _target_mesh_instance.material_override as StandardMaterial3D
	if material == null:
		material = _target_mesh_instance.get_active_material(0) as StandardMaterial3D
	if material == null:
		material = StandardMaterial3D.new()
	else:
		material = material.duplicate() as StandardMaterial3D

	material.albedo_texture = ImageTexture.create_from_image(image)
	material.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	_target_mesh_instance.material_override = material


func set_from_text_image(text_image: String) -> void:
	text_image = remove_from_text_any_other_char_that_is_not_01(text_image)
	var packed_byte_array := PackedByteArray()
	for i in range(LEDS_TEXTURE_SIZE_HEIGHT):
		var byte: int = 0
		for j in range(LEDS_TEXTURE_SIZE_WIDTH):
			var bit_index: int = j
			if text_image[i * LEDS_TEXTURE_SIZE_WIDTH + j] == "1":
				byte |= 1 << bit_index
		packed_byte_array.append(byte)
	set_texture_with_packed_byte_array(packed_byte_array)


func remove_from_text_any_other_char_that_is_not_01(text_image: String) -> String:
	var result := ""
	for char in text_image:
		if char == "0" or char == "1":
			result += char
	return result

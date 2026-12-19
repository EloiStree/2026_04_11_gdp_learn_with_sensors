class_name IotFacade3DSetMicroBitLeds5x5
extends Node3D


signal on_packed_byte_array_to_set(packed_bytes: PackedByteArray)
signal on_text_image_to_set(text: String)

signal on_float_array_to_set(float_array: Array[float])
signal on_boolean_array_to_set(boolean_array: Array[bool])
signal on_color_array_to_set(color_array: Array[Color])
signal on_refresh_leds_texture_request()
func set_from_text_image(text: String) -> void:
	on_text_image_to_set.emit(text)

func set_from_packed_byte_array(packed_bytes: PackedByteArray) -> void:
	on_packed_byte_array_to_set.emit(packed_bytes)

func set_from_float_array(float_array: Array[float]) -> void:
	on_float_array_to_set.emit(float_array)

func set_from_boolean_array(boolean_array: Array[bool]) -> void:
	on_boolean_array_to_set.emit(boolean_array)

func set_from_color_array(color_array: Array[Color]) -> void:
	on_color_array_to_set.emit(color_array)

func refresh_leds_texture() -> void:
	on_refresh_leds_texture_request.emit()

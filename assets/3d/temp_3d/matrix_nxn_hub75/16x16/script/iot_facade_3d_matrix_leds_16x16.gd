class_name IotFacade3DMatrixLeds16x16
extends Node3D


signal on_packed_byte_array_set_request(packed_byte_array: PackedByteArray)
signal on_text_image_set_request(text_image: String)



func set_with_packed_byte_array(packed_byte_array: PackedByteArray) -> void:
	emit_signal("on_packed_byte_array_set_request", packed_byte_array)

func set_with_random_value() -> void:
	var random_packed_byte_array := PackedByteArray()
	for i in range(32):
		random_packed_byte_array.append(randi() % 256)
	set_with_packed_byte_array(random_packed_byte_array)

func set_all_leds_on() -> void:
	var packed_byte_array := PackedByteArray()
	for i in range(32):
		packed_byte_array.append(255)
	set_with_packed_byte_array(packed_byte_array)

func set_all_leds_off() -> void:
	var packed_byte_array := PackedByteArray()
	for i in range(32):
		packed_byte_array.append(0)
	set_with_packed_byte_array(packed_byte_array)


func set_from_text_image(text_image: String) -> void:
	on_text_image_set_request.emit(text_image)

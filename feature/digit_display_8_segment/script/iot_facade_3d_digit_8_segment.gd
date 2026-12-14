class_name IotFacade3dDigit8Segment
extends Node3D

@export var _set_segment_one_by_one:IotDigit8SegmentOnOff
@export var _set_segment_with_char:IotDigit8SegmentWithLetter

func set_with_loaded_char(text_char:String):
	_set_segment_with_char.set_digit_from_char(text_char)

func set_with_text_image(text_image:String):
	_set_segment_with_char.set_digit_from_string_image_0_1(text_image)
	
func set_all_at_random():
	_set_segment_one_by_one.set_all_at_random()
func set_all_on():
	_set_segment_one_by_one.set_all_on()
	
func set_all_off():
	_set_segment_one_by_one.set_all_off()

func set_on_off(is_on:bool):
	_set_segment_one_by_one.set_all_on_off(is_on)

func set_dot(is_on:bool):
	_set_segment_one_by_one.set_segment_dot(is_on)
	
func set_segment_1(is_on:bool):
	_set_segment_one_by_one.set_segment_1(is_on)
func set_segment_2(is_on:bool):
	_set_segment_one_by_one.set_segment_2(is_on)
func set_segment_3(is_on:bool):
	_set_segment_one_by_one.set_segment_3(is_on)

func set_segment_5(is_on:bool):
	_set_segment_one_by_one.set_segment_5(is_on)

func set_segment_7(is_on:bool):
	_set_segment_one_by_one.set_segment_7(is_on)
func set_segment_8(is_on:bool):
	_set_segment_one_by_one.set_segment_8(is_on)
func set_segment_9(is_on:bool):
	_set_segment_one_by_one.set_segment_9(is_on)

func set_with_a_byte_format_abcdefgdp(byte:int):
	_set_segment_one_by_one.set_segment_from_a_byte(byte)

func set_with_packed_byte_array_format_abcdefgdp(packed_bytes:PackedByteArray):
	_set_segment_one_by_one.set_segment_from_a_packed_byte_array(packed_bytes)

func clear_and_load_char_images_from_text(text_image:String):
	_set_segment_with_char.clear_and_load_char_images_from_text(text_image)

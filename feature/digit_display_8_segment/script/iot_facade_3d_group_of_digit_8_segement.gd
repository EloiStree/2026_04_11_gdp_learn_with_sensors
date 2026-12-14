class_name IotFacade3dGroupOfDigit8Segment
extends Node3D


@export var _digit8_left_right:Array[IotFacade3dDigit8Segment]
	


func set_with_packed_byte_array_abcdefgdp_left_right(pack:PackedByteArray):
	for i in range(_digit8_left_right.size()):
		var digit = _digit8_left_right[i]
		digit.set_with_packed_byte_array_abcdefgdp(pack)


func get_digit_facade_by_index_left_to_right(index_0_to_size:int)->IotFacade3dDigit8Segment:
	if index_0_to_size>=0 and index_0_to_size<_digit8_left_right.size():
		return _digit8_left_right[index_0_to_size]
	return null

func get_digit_facade_by_index_right_to_left(index_0_to_size:int)->IotFacade3dDigit8Segment:
	var size = _digit8_left_right.size()
	if index_0_to_size>=0 and index_0_to_size<size:
		return _digit8_left_right[size-1-index_0_to_size]
	return null


func turn_all_digits_off():
	for digit in _digit8_left_right:
		digit.set_all_off()

func turn_all_digits_on():
	for digit in _digit8_left_right:
		digit.set_all_on()

func turn_all_digits_on_off(is_on:bool):
	for digit in _digit8_left_right:
		digit.set_all_on_off(is_on)

func set_all_digits_at_random():
	for digit in _digit8_left_right:
		digit.set_all_at_random()

func set_digit_text(text:String):
	var text_length = text.length()
	var count = _digit8_left_right.size()
	var index = 0
	turn_all_digits_off()
	for c in text:
		if index>=count:
			break
		var digit = _digit8_left_right[index]
		digit.set_with_loaded_char(c)
		index+=1

func clear_and_load_char_images_from_text(text_to_load:String):
	for digit in _digit8_left_right:
		digit.clear_and_load_char_images_from_text(text_to_load)


func set_digit_with_index_and_char(index_0_to_size:int, char:String):
	if index_0_to_size>=0 and index_0_to_size<_digit8_left_right.size():
		var digit = _digit8_left_right[index_0_to_size]
		digit.set_with_loaded_char(char)

	

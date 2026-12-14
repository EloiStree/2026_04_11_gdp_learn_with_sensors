class_name IotDigit8SegmentOnOff
extends Node

enum NameOfDigitSegment8 {
	SEGMENT_0,
	SEGMENT_1,
	SEGMENT_2,
	SEGMENT_3,
	SEGMENT_5,
	SEGMENT_7,
	SEGMENT_8,
	SEGMENT_9,
}

@export var _segment_0:Node3D
@export var _segment_1:Node3D
@export var _segment_2:Node3D
@export var _segment_3:Node3D
@export var _segment_5:Node3D
@export var _segment_7:Node3D
@export var _segment_8:Node3D
@export var _segment_9:Node3D


func set_on_off_segment(is_on:bool , node:Node3D):
	if is_on:
		node.show()
	else:
		node.hide()

func set_segment_on_off_with_enum(enum_value: NameOfDigitSegment8, is_on:bool):
	match enum_value:
		NameOfDigitSegment8.SEGMENT_0: set_on_off_segment(is_on,_segment_0)
		NameOfDigitSegment8.SEGMENT_1: set_on_off_segment(is_on,_segment_1)
		NameOfDigitSegment8.SEGMENT_2: set_on_off_segment(is_on,_segment_2)
		NameOfDigitSegment8.SEGMENT_3: set_on_off_segment(is_on,_segment_3)
		NameOfDigitSegment8.SEGMENT_5: set_on_off_segment(is_on,_segment_5)
		NameOfDigitSegment8.SEGMENT_7: set_on_off_segment(is_on,_segment_7)
		NameOfDigitSegment8.SEGMENT_8: set_on_off_segment(is_on,_segment_8)
		NameOfDigitSegment8.SEGMENT_9: set_on_off_segment(is_on,_segment_9)

func set_segment_on_off_with_match_string(value_untyped:String, is_on:bool):
	value_untyped = value_untyped.strip_edges().to_upper()
	match value_untyped:

		["0","DOT"]: set_on_off_segment(is_on,_segment_0)
		["1","DL"]: set_on_off_segment(is_on,_segment_1)
		["2","D"]: set_on_off_segment(is_on,_segment_2)
		["3","DR"]: set_on_off_segment(is_on,_segment_3)
		["5","C"]: set_on_off_segment(is_on,_segment_5)
		["7","TL"]: set_on_off_segment(is_on,_segment_7)
		["8","T"]: set_on_off_segment(is_on,_segment_8)
		["9","TR"]: set_on_off_segment(is_on,_segment_9)

var _segment_array:Array[Node3D] = []

func _ready():
		_segment_array = []
		_segment_array.append(_segment_0)
		_segment_array.append(_segment_1)
		_segment_array.append(_segment_2)
		_segment_array.append(_segment_3)
		_segment_array.append(_segment_5)
		_segment_array.append(_segment_7)
		_segment_array.append(_segment_8)
		_segment_array.append(_segment_9)

func set_all_off():
	for segment in _segment_array:
		set_on_off_segment(false,segment)

func set_all_on():
	for segment in _segment_array:
		set_on_off_segment(true,segment)


func set_all_on_off(is_on:bool):
	if is_on:
		set_all_on()
	else:
		set_all_off()

func set_all_at_random():
	for segment in _segment_array:
		var is_on = randi() % 2 == 0
		set_on_off_segment(is_on,segment)

func set_segment_0(is_on:bool):
	set_on_off_segment(is_on,_segment_0)

func set_segment_1(is_on:bool):
	set_on_off_segment(is_on,_segment_1)

func set_segment_2(is_on:bool):
	set_on_off_segment(is_on,_segment_2)

func set_segment_3(is_on:bool):
	set_on_off_segment(is_on,_segment_3)

func set_segment_5(is_on:bool):
	set_on_off_segment(is_on,_segment_5)

func set_segment_7(is_on:bool):
	set_on_off_segment(is_on,_segment_7)

func set_segment_8(is_on:bool):
	set_on_off_segment(is_on,_segment_8)

func set_segment_9(is_on:bool):
	set_on_off_segment(is_on,_segment_9)

func set_segment_dot(is_on:bool):
	set_on_off_segment(is_on,_segment_0)

###
#Standard segment order: A, B, C, D, E, F, G, DP
#
# For byte representation:
# - Bit 7 = A
# - Bit 6 = B
# - Bit 5 = C
# - Bit 4 = D
# - Bit 3 = E
# - Bit 2 = F
# - Bit 1 = G
# - Bit 0 = DP

func set_segment_from_a_byte(byte_value: int):
	set_segment_on_off_with_enum(NameOfDigitSegment8.SEGMENT_8, (byte_value & 0b10000000) != 0)
	set_segment_on_off_with_enum(NameOfDigitSegment8.SEGMENT_9, (byte_value & 0b01000000) != 0)
	set_segment_on_off_with_enum(NameOfDigitSegment8.SEGMENT_3, (byte_value & 0b00100000) != 0)
	set_segment_on_off_with_enum(NameOfDigitSegment8.SEGMENT_2, (byte_value & 0b00010000) != 0)
	set_segment_on_off_with_enum(NameOfDigitSegment8.SEGMENT_1, (byte_value & 0b00001000) != 0)
	set_segment_on_off_with_enum(NameOfDigitSegment8.SEGMENT_7, (byte_value & 0b00000100) != 0)
	set_segment_on_off_with_enum(NameOfDigitSegment8.SEGMENT_5, (byte_value & 0b00000010) != 0)
	set_segment_on_off_with_enum(NameOfDigitSegment8.SEGMENT_0, (byte_value & 0b00000001) != 0)

func set_segment_from_a_packed_byte_array(byte_array: PackedByteArray):
	if byte_array.size() > 0:
		set_segment_from_a_byte(byte_array[0])
	else:
		set_all_off()
	


func set_with_digit_char(char:String):
	if char in CHAR_TO_BYTE:
		set_segment_from_a_byte(CHAR_TO_BYTE[char])

const CHAR_TO_BYTE:Dictionary[String,int]={
	" ": 0b00000000,
	".": 0b00000001,
	"_": 0b00010000,
	"-": 0b00000010,
	"‾": 0b10000000,
	"/": 0b01001010,
	"\\": 0b00100110,
	"=": 0b00010010,
	"[": 0b10011100,
	"]": 0b11110000,
	"{": 0b10011100,
	"}": 0b11110000,
	"(": 0b10011100,
	")": 0b11110000,
	"0": 0b11111100,
	"1": 0b01100000,
	"2": 0b11011010,
	"3": 0b11110010,
	"4": 0b01100110,
	"5": 0b10110110,
	"6": 0b10111110,
	"7": 0b11100000,
	"8": 0b11111110,
	"9": 0b11110110,

	# A B C D E F G dp
	"A": 0b11101110,
	"B": 0b00111110,
	"C": 0b10011100,
	"D": 0b01111010,
	"E": 0b10011110,
	"F": 0b10001110,
	"G": 0b10111100,
	"H": 0b01101110,
	"I": 0b01100000,
	"J": 0b01111000,
	"K": 0b01101110,
	"L": 0b00011100,
	"M": 0b11101100,
	"N": 0b00101010,
	"O": 0b11111100,
	"P": 0b11001110,
	"Q": 0b11100110,
	"R": 0b00001010,
	"S": 0b10110110,
	"T": 0b00011110,
	"U": 0b01111100,
	"V": 0b01111100,
	"W": 0b01111100,
	"X": 0b01101110,
	"Y": 0b01110110,
	"Z": 0b11011010,
	"a": 0b11111010,
	"b": 0b00111110,
	"c": 0b00011010,
	"d": 0b01111010,
	"e": 0b11011110,
	"f": 0b10001110,
	"g": 0b11110110,
	"h": 0b00101110,
	"i": 0b00100000,
	"j": 0b01110000,
	"k": 0b00101110,
	"l": 0b00001100,
	"m": 0b00101010,
	"n": 0b00101010,
	"o": 0b00111010,
	"p": 0b11001110,
	"q": 0b11100110,
	"r": 0b00001010,
	"s": 0b10110110,
	"t": 0b00011110,
	"u": 0b00111000,
	"v": 0b00111000,
	"w": 0b00111000,
	"x": 0b01101110,
	"y": 0b01110110,
	"z": 0b11011010,

	
	
}

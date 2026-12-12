class_name SensorSetDigit16SegmentOnOff
extends Node


enum NameOfDigitSegment16 {
	SEGMENT_0,
	SEGMENT_1,
	SEGMENT_2,
	SEGMENT_3,
	SEGMENT_4,
	SEGMENT_6,
	SEGMENT_7,
	SEGMENT_8,
	SEGMENT_9,
	SEGMENT_TL,
	SEGMENT_TR,
	SEGMENT_RT,
	SEGMENT_RD,
	SEGMENT_DR,
	SEGMENT_DL,
	SEGMENT_LD,
	SEGMENT_LT
}

@export var segment_0:Node3D
@export var segment_1:Node3D
@export var segment_2:Node3D
@export var segment_3:Node3D
@export var segment_4:Node3D
@export var segment_6:Node3D
@export var segment_7:Node3D
@export var segment_8:Node3D
@export var segment_9:Node3D
@export var segment_tl:Node3D
@export var segment_tr:Node3D
@export var segment_rt:Node3D
@export var segment_rd:Node3D
@export var segment_dr:Node3D
@export var segment_dl:Node3D
@export var segment_ld:Node3D
@export var segment_lt:Node3D


func set_on_off_segment(is_on:bool , node:Node3D):
	if is_on:
		node.show()
	else:
		node.hide()

func set_segment_on_off_with_enum(enum_value: NameOfDigitSegment16, is_on:bool):
	match enum_value:
		NameOfDigitSegment16.SEGMENT_0: set_on_off_segment(is_on,segment_0)
		NameOfDigitSegment16.SEGMENT_1: set_on_off_segment(is_on,segment_1)
		NameOfDigitSegment16.SEGMENT_2: set_on_off_segment(is_on,segment_2)
		NameOfDigitSegment16.SEGMENT_3: set_on_off_segment(is_on,segment_3)
		NameOfDigitSegment16.SEGMENT_4: set_on_off_segment(is_on,segment_4)
		NameOfDigitSegment16.SEGMENT_6: set_on_off_segment(is_on,segment_6)
		NameOfDigitSegment16.SEGMENT_7: set_on_off_segment(is_on,segment_7)
		NameOfDigitSegment16.SEGMENT_8: set_on_off_segment(is_on,segment_8)
		NameOfDigitSegment16.SEGMENT_9: set_on_off_segment(is_on,segment_9)
		NameOfDigitSegment16.SEGMENT_TL: set_on_off_segment(is_on,segment_tl)
		NameOfDigitSegment16.SEGMENT_TR: set_on_off_segment(is_on,segment_tr)
		NameOfDigitSegment16.SEGMENT_RT: set_on_off_segment(is_on,segment_rt)
		NameOfDigitSegment16.SEGMENT_RD: set_on_off_segment(is_on,segment_rd)
		NameOfDigitSegment16.SEGMENT_DR: set_on_off_segment(is_on,segment_dr)
		NameOfDigitSegment16.SEGMENT_DL: set_on_off_segment(is_on,segment_dl)
		NameOfDigitSegment16.SEGMENT_LD: set_on_off_segment(is_on,segment_ld)
		NameOfDigitSegment16.SEGMENT_LT: set_on_off_segment(is_on,segment_lt)

func set_segment_on_off_with_match_string(value_untyped:String, is_on:bool):
	value_untyped = value_untyped.strip_edges().to_upper()
	match value_untyped:

		["0","DOT"]: set_on_off_segment(is_on,segment_0)
		["1","SE"]: set_on_off_segment(is_on,segment_1)
		["2","S"]: set_on_off_segment(is_on,segment_2)
		["3","SW","SO"]: set_on_off_segment(is_on,segment_3)
		["4","E"]: set_on_off_segment(is_on,segment_4)
		["6","W","O"]: set_on_off_segment(is_on,segment_6)
		["7","NE"]: set_on_off_segment(is_on,segment_7)
		["8","N"]: set_on_off_segment(is_on,segment_8)
		["9","NW","NO"]: set_on_off_segment(is_on,segment_9)
		["TL"]: set_on_off_segment(is_on,segment_tl)
		["TR"]: set_on_off_segment(is_on,segment_tr)
		["RT"]: set_on_off_segment(is_on,segment_rt)
		["RD"]: set_on_off_segment(is_on,segment_rd)
		["DR"]: set_on_off_segment(is_on,segment_dr)
		["DL"]: set_on_off_segment(is_on,segment_dl)
		["LD"]: set_on_off_segment(is_on,segment_ld)
		["LT"]: set_on_off_segment(is_on,segment_lt)


func set_segment_on_off_with_standard_name(value:String, is_on:bool):
	match value:
		"A1": set_on_off_segment(is_on,segment_tl)
		"A2": set_on_off_segment(is_on,segment_tr)
		"B": set_on_off_segment(is_on,segment_rt)
		"C": set_on_off_segment(is_on,segment_rd)
		"D1": set_on_off_segment(is_on,segment_dl)
		"D2": set_on_off_segment(is_on,segment_dr)
		"E": set_on_off_segment(is_on,segment_ld)
		"F": set_on_off_segment(is_on,segment_lt)
		"G1": set_on_off_segment(is_on,segment_4)
		"G2": set_on_off_segment(is_on,segment_6)
		"H": set_on_off_segment(is_on,segment_7)
		"J": set_on_off_segment(is_on,segment_8)
		"K": set_on_off_segment(is_on,segment_9)
		"L": set_on_off_segment(is_on,segment_3)
		"M": set_on_off_segment(is_on,segment_2)
		"N": set_on_off_segment(is_on,segment_1)
		"DP": set_on_off_segment(is_on,segment_0)

func set_with_packed_byte_array(bytes:PackedByteArray):

	var byte_left :int=0
	var byte_right :int= 0
	var byte_dot:int=0
	if bytes.size() > 0:
		byte_left = bytes[0]
	if bytes.size() > 1:
		byte_right = bytes[1]
	if bytes.size() > 2:
		byte_dot = bytes[2]
	var bytes_as_text_binary: String = (
		String.num_int64(byte_left, 2) + String.num_int64(byte_right, 2) +
		String.num_int64(byte_dot, 2)
	)
	set_segment_on_off_with_standard_name("A1", bytes_as_text_binary[0]=="1")
	set_segment_on_off_with_standard_name("A2", bytes_as_text_binary[1]=="1")
	set_segment_on_off_with_standard_name("B", bytes_as_text_binary[2]=="1")
	set_segment_on_off_with_standard_name("C", bytes_as_text_binary[3]=="1")
	set_segment_on_off_with_standard_name("D1", bytes_as_text_binary[4]=="1")
	set_segment_on_off_with_standard_name("D2", bytes_as_text_binary[5]=="1")
	set_segment_on_off_with_standard_name("E", bytes_as_text_binary[6]=="1")
	set_segment_on_off_with_standard_name("F", bytes_as_text_binary[7]=="1")
	set_segment_on_off_with_standard_name("G1", bytes_as_text_binary[8]=="1")
	set_segment_on_off_with_standard_name("G2", bytes_as_text_binary[9]=="1")
	set_segment_on_off_with_standard_name("H", bytes_as_text_binary[10]=="1")
	set_segment_on_off_with_standard_name("J", bytes_as_text_binary[11]=="1")
	set_segment_on_off_with_standard_name("K", bytes_as_text_binary[12]=="1")
	set_segment_on_off_with_standard_name("L", bytes_as_text_binary[13]=="1")
	set_segment_on_off_with_standard_name("M", bytes_as_text_binary[14]=="1")
	set_segment_on_off_with_standard_name("N", bytes_as_text_binary[15]=="1")
	set_segment_on_off_with_standard_name("DP", bytes_as_text_binary[16]=="1")

var segment_array:Array[Node3D] = []

func _ready():
		segment_array = []
		segment_array.append(segment_0)
		segment_array.append(segment_1)
		segment_array.append(segment_2)
		segment_array.append(segment_3)
		segment_array.append(segment_4)
		segment_array.append(segment_6)
		segment_array.append(segment_7)
		segment_array.append(segment_8)
		segment_array.append(segment_9)
		segment_array.append(segment_tl)
		segment_array.append(segment_tr)
		segment_array.append(segment_rt)	
		segment_array.append(segment_rd)
		segment_array.append(segment_dr)
		segment_array.append(segment_dl)
		segment_array.append(segment_ld)
		segment_array.append(segment_lt)


func set_all_off():
	for segment in segment_array:
		set_on_off_segment(false,segment)

func set_all_on():
	for segment in segment_array:
		set_on_off_segment(true,segment)


func set_all_on_off(is_on:bool):
	if is_on:
		set_all_on()
	else:
		set_all_off()

func set_all_at_random():
	for segment in segment_array:
		var is_on = randi() % 2 == 0
		set_on_off_segment(is_on,segment)



func set_segment_0(is_on:bool):
	set_on_off_segment(is_on,segment_0)

func set_segment_1(is_on:bool):
	set_on_off_segment(is_on,segment_1)

func set_segment_2(is_on:bool):
	set_on_off_segment(is_on,segment_2)

func set_segment_3(is_on:bool):
	set_on_off_segment(is_on,segment_3)

func set_segment_4(is_on:bool):
	set_on_off_segment(is_on,segment_4)


func set_segment_6(is_on:bool):
	set_on_off_segment(is_on,segment_6)

func set_segment_7(is_on:bool):
	set_on_off_segment(is_on,segment_7)

func set_segment_8(is_on:bool):
	set_on_off_segment(is_on,segment_8)

func set_segment_9(is_on:bool):
	set_on_off_segment(is_on,segment_9)

func set_segment_top_left(is_on:bool):
	set_on_off_segment(is_on,segment_tl)
	
func set_segment_top_right(is_on:bool):
	set_on_off_segment(is_on,segment_tr)

func set_segment_right_top(is_on:bool):
	set_on_off_segment(is_on,segment_rt)	

func set_segment_right_down(is_on:bool):
	set_on_off_segment(is_on,segment_rd)

func set_segment_down_right(is_on:bool):
	set_on_off_segment(is_on,segment_dr)	

func set_segment_down_left(is_on:bool):
	set_on_off_segment(is_on,segment_dl)

func set_segment_left_down(is_on:bool):
	set_on_off_segment(is_on,segment_ld)

func set_segment_left_top(is_on:bool):
	set_on_off_segment(is_on,segment_lt)


func set_segment_dot(is_on:bool):
	set_on_off_segment(is_on,segment_0)

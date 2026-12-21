class_name IotFacade3DGreenCross16x16
extends Node3D


@export var _grid_0_16x16_top: IotMatrixNxNChangeLedsTextureOnMaterial
@export var _grid_1_16x16_left: IotMatrixNxNChangeLedsTextureOnMaterial
@export var _grid_2_16x16_center: IotMatrixNxNChangeLedsTextureOnMaterial
@export var _grid_3_16x16_right: IotMatrixNxNChangeLedsTextureOnMaterial
@export var _grid_4_16x16_down: IotMatrixNxNChangeLedsTextureOnMaterial


@export var _led_color_high: Color = Color("#00FF00")
@export var _led_color_low: Color = Color("#003300")


func _ready() -> void:
	_grid_0_16x16_top.set_led_color_when_high(_led_color_high)
	_grid_0_16x16_top.set_led_color_when_low(_led_color_low)
	_grid_1_16x16_left.set_led_color_when_high(_led_color_high)
	_grid_1_16x16_left.set_led_color_when_low(_led_color_low)
	_grid_2_16x16_center.set_led_color_when_high(_led_color_high)
	_grid_2_16x16_center.set_led_color_when_low(_led_color_low)
	_grid_3_16x16_right.set_led_color_when_high(_led_color_high)
	_grid_3_16x16_right.set_led_color_when_low(_led_color_low)
	_grid_4_16x16_down.set_led_color_when_high(_led_color_high)
	_grid_4_16x16_down.set_led_color_when_low(_led_color_low)


func set_with_packed_byte_array(packed_bytes: PackedByteArray) -> void:

	# one bit per cell means top is compoaste of16x16 = 64 bits = 256 bits = 32 bytes
	# we have four square 5x32 bytes  =160
	if packed_bytes.size() == 160:
		var pack_0:PackedByteArray = packed_bytes.slice(0, 32)
		var pack_1:PackedByteArray = packed_bytes.slice(32, 64)
		var pack_2:PackedByteArray = packed_bytes.slice(64, 96)
		var pack_3:PackedByteArray = packed_bytes.slice(96, 128)
		var pack_4:PackedByteArray = packed_bytes.slice(128, 160)

		_grid_0_16x16_top.set_next_frame_with_packed_byte_array(pack_0)
		_grid_1_16x16_left.set_next_frame_with_packed_byte_array(pack_1)
		_grid_2_16x16_center.set_next_frame_with_packed_byte_array(pack_2)
		_grid_3_16x16_right.set_next_frame_with_packed_byte_array(pack_3)
		_grid_4_16x16_down.set_next_frame_with_packed_byte_array(pack_4)
		refresh_all_textures()

	# one byte per cell means top is compoaste of 16x16 bytes = 256 bytes = 2048 bits
	# we have four square 5x256 bytes  = 1280
	if packed_bytes.size() == 1280:
		var pack_0:PackedByteArray = packed_bytes.slice(0, 256)
		var pack_1:PackedByteArray = packed_bytes.slice(256, 512)
		var pack_2:PackedByteArray = packed_bytes.slice(512, 768)
		var pack_3:PackedByteArray = packed_bytes.slice(768, 1024)
		var pack_4:PackedByteArray = packed_bytes.slice(1024, 1280)

		_grid_0_16x16_top.set_next_frame_with_packed_byte_array(pack_0)
		_grid_1_16x16_left.set_next_frame_with_packed_byte_array(pack_1)
		_grid_2_16x16_center.set_next_frame_with_packed_byte_array(pack_2)
		_grid_3_16x16_right.set_next_frame_with_packed_byte_array(pack_3)
		_grid_4_16x16_down.set_next_frame_with_packed_byte_array(pack_4)
		refresh_all_textures()


	# when you use rgb you have three time the size of one byte per cell
	# so for 16x16 cells we have 256 bytes * 3 = 768 bytes per grid
	# for five grids we have 768 * 5 = 3840 bytes
	if packed_bytes.size() == 3840:
		var pack_0:PackedByteArray = packed_bytes.slice(0, 768)
		var pack_1:PackedByteArray = packed_bytes.slice(768, 1536)
		var pack_2:PackedByteArray = packed_bytes.slice(1536, 2304)
		var pack_3:PackedByteArray = packed_bytes.slice(2304, 3072)
		var pack_4:PackedByteArray = packed_bytes.slice(3072, 3840)

		_grid_0_16x16_top.set_next_frame_with_packed_byte_array(pack_0)
		_grid_1_16x16_left.set_next_frame_with_packed_byte_array(pack_1)
		_grid_2_16x16_center.set_next_frame_with_packed_byte_array(pack_2)
		_grid_3_16x16_right.set_next_frame_with_packed_byte_array(pack_3)
		_grid_4_16x16_down.set_next_frame_with_packed_byte_array(pack_4)
		refresh_all_textures()



	# (48x48)/8= 288
	# 48x48= 2304
	# 48x48*3= 6912

	var corner_top_left:Vector2i = Vector2i(0, 0)
	if packed_bytes.size() == 288:
		## If the sender is lazy and send a 2D array of 48x48 bits instead of optimised format
		## Could be code but I am lazy to implement it now
		corner_top_left= Vector2i(16, 0)
		var square_0 :PackedByteArray = extract_square_from_packed_bytes_in_bit_format(packed_bytes, corner_top_left)
		corner_top_left = Vector2i(0, 16)
		var square_1 :PackedByteArray = extract_square_from_packed_bytes_in_bit_format(packed_bytes, corner_top_left)
		corner_top_left = Vector2i(16, 16)
		var square_2 :PackedByteArray = extract_square_from_packed_bytes_in_bit_format(packed_bytes, corner_top_left)
		corner_top_left = Vector2i(32, 16)
		var square_3 :PackedByteArray = extract_square_from_packed_bytes_in_bit_format(packed_bytes, corner_top_left)
		corner_top_left = Vector2i(16, 32)
		var square_4 :PackedByteArray = extract_square_from_packed_bytes_in_bit_format(packed_bytes, corner_top_left)
		_grid_0_16x16_top.set_next_frame_with_packed_byte_array(square_0)
		_grid_1_16x16_left.set_next_frame_with_packed_byte_array(square_1)
		_grid_2_16x16_center.set_next_frame_with_packed_byte_array(square_2)
		_grid_3_16x16_right.set_next_frame_with_packed_byte_array(square_3)
		_grid_4_16x16_down.set_next_frame_with_packed_byte_array(square_4)
		refresh_all_textures()

	if packed_bytes.size() == 2304:
		## If the sender is lazy and send a 2D array of 48x48 bits instead of optimised format
		## Could be code but I am lazy to implement it now
		corner_top_left = Vector2i(16, 0)
		var square_0 :PackedByteArray = extract_square_from_packed_bytes_in_grayscale_format(packed_bytes, corner_top_left)
		corner_top_left = Vector2i(0, 16)
		var square_1 :PackedByteArray = extract_square_from_packed_bytes_in_grayscale_format(packed_bytes, corner_top_left)
		corner_top_left = Vector2i(16, 16)
		var square_2 :PackedByteArray = extract_square_from_packed_bytes_in_grayscale_format(packed_bytes, corner_top_left)
		corner_top_left = Vector2i(32, 16)
		var square_3 :PackedByteArray = extract_square_from_packed_bytes_in_grayscale_format(packed_bytes, corner_top_left)
		corner_top_left = Vector2i(16, 32)
		var square_4 :PackedByteArray = extract_square_from_packed_bytes_in_grayscale_format(packed_bytes, corner_top_left)
		_grid_0_16x16_top.set_next_frame_with_packed_byte_array(square_0)
		_grid_1_16x16_left.set_next_frame_with_packed_byte_array(square_1)
		_grid_2_16x16_center.set_next_frame_with_packed_byte_array(square_2)
		_grid_3_16x16_right.set_next_frame_with_packed_byte_array(square_3)
		_grid_4_16x16_down.set_next_frame_with_packed_byte_array(square_4)
		refresh_all_textures()


	if packed_bytes.size() == 6912:
		## If the sender is lazy and send a 2D array of 48x48 bits instead of optimised format
		## Could be code but I am lazy to implement it now
		
		corner_top_left = Vector2i(16, 0)
		var square_0 :PackedByteArray = extract_square_from_packed_bytes_in_rgb_format(packed_bytes, corner_top_left)
		corner_top_left = Vector2i(0, 16)
		var square_1 :PackedByteArray = extract_square_from_packed_bytes_in_rgb_format(packed_bytes, corner_top_left)
		corner_top_left = Vector2i(16, 16)
		var square_2 :PackedByteArray = extract_square_from_packed_bytes_in_rgb_format(packed_bytes, corner_top_left)
		corner_top_left = Vector2i(32, 16)
		var square_3 :PackedByteArray = extract_square_from_packed_bytes_in_rgb_format(packed_bytes, corner_top_left)
		corner_top_left = Vector2i(16, 32)
		var square_4 :PackedByteArray = extract_square_from_packed_bytes_in_rgb_format(packed_bytes, corner_top_left)
		_grid_0_16x16_top.set_next_frame_with_packed_byte_array(square_0)
		_grid_1_16x16_left.set_next_frame_with_packed_byte_array(square_1)
		_grid_2_16x16_center.set_next_frame_with_packed_byte_array(square_2)
		_grid_3_16x16_right.set_next_frame_with_packed_byte_array(square_3)
		_grid_4_16x16_down.set_next_frame_with_packed_byte_array(square_4)
		refresh_all_textures()




func refresh_all_textures() -> void:
	_grid_0_16x16_top.refresh_texture_with_temporary_color_array()
	_grid_1_16x16_left.refresh_texture_with_temporary_color_array()
	_grid_2_16x16_center.refresh_texture_with_temporary_color_array()
	_grid_3_16x16_right.refresh_texture_with_temporary_color_array()
	_grid_4_16x16_down.refresh_texture_with_temporary_color_array()




func extract_square_from_packed_bytes_in_bit_format(packed_bytes:PackedByteArray, corner:Vector2i) -> PackedByteArray:
	## NEED TO BE VERIFIED
	var square:PackedByteArray = PackedByteArray()
	for y in range(16):
		for x in range(16):
			var bit_index:int = (corner.y + y) * 48 + (corner.x + x)
			var byte_index:int = bit_index / 8
			var bit_offset:int = bit_index % 8
			var bit:int = (packed_bytes[byte_index] >> (7 - bit_offset)) & 1
			if x % 8 == 0:
				square.append(0)
			square[square.size() - 1] |= bit << (7 - (x % 8))
	return square


func extract_square_from_packed_bytes_in_rgb_format(packed_bytes:PackedByteArray, corner:Vector2i) -> PackedByteArray:
	## NEED TO BE VERIFIED
	var square:PackedByteArray = PackedByteArray()
	for y in range(16):
		for x in range(16):
			var index:int = ((corner.y + y) * 48 + (corner.x + x)) * 3
			square.append(packed_bytes[index])
			square.append(packed_bytes[index + 1])
			square.append(packed_bytes[index + 2])
	return square


func extract_square_from_packed_bytes_in_grayscale_format(packed_bytes:PackedByteArray, corner:Vector2i) -> PackedByteArray:
	## NEED TO BE VERIFIED
	var square:PackedByteArray = PackedByteArray()
	for y in range(16):
		for x in range(16):
			var index:int = (corner.y + y) * 48 + (corner.x + x)
			square.append(packed_bytes[index])
	return square

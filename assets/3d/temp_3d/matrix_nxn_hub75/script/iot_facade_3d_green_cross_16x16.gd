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


func refresh_all_textures() -> void:
	_grid_0_16x16_top.refresh_texture_with_temporary_color_array()
	_grid_1_16x16_left.refresh_texture_with_temporary_color_array()
	_grid_2_16x16_center.refresh_texture_with_temporary_color_array()
	_grid_3_16x16_right.refresh_texture_with_temporary_color_array()
	_grid_4_16x16_down.refresh_texture_with_temporary_color_array()

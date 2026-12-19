class_name IotMicroBitSet5x5LedsTexture
extends Node

const LEDS_COUNT: int = 25
const LEDS_ROWS: int = 5
const LEDS_COLUMNS: int = 5

signal on_texture_updated(texture: ImageTexture)

@export var _mesh_to_affect: MeshInstance3D
@export var _material_to_duplicate: StandardMaterial3D
@export var _duplicated_material: StandardMaterial3D
@export var _leds_array: Array[Color]

@export var _max_light_color: Color = Color("#FF0000")
@export var _min_light_color: Color = Color("#440000")
@export var _no_light_color: Color = Color("#000000")

var _texture: ImageTexture


func _ready() -> void:
	if _material_to_duplicate and not _duplicated_material:
		_duplicated_material = _material_to_duplicate.duplicate() as StandardMaterial3D
	refresh_leds_texture()


func set_array_with_float(float_array: Array[float]) -> void:
	_leds_array.clear()
	for value in float_array:
		if value <= 0.0:
			_leds_array.append(_no_light_color)
		else:
			var color_value: float = clampf(value, 0.0, 1.0)
			_leds_array.append(_min_light_color.lerp(_max_light_color, color_value))
	refresh_leds_texture()


func set_array_with_boolean(boolean_array: Array[bool]) -> void:
	_leds_array.clear()
	for value in boolean_array:
		_leds_array.append(_max_light_color if value else _no_light_color)
	refresh_leds_texture()


func set_array_with_colors(color_array: Array[Color]) -> void:
	_leds_array.clear()
	for color in color_array:
		_leds_array.append(color)
	refresh_leds_texture()


func set_leds_from_packed_byte_array(packed_bytes: PackedByteArray) -> void:
	
	var sized: int = packed_bytes.size()
	if sized <= 5:
		set_leds_from_packed_byte_array_on_off_bit(packed_bytes)
	elif sized <= 25:
		set_leds_from_packed_byte_array_grayscale(packed_bytes)
	else:
		set_leds_from_packed_byte_array_rgb_strip(packed_bytes)


func set_leds_from_packed_byte_array_rgb_strip(packed_bytes: PackedByteArray) -> void:
	_leds_array.clear()
	for i in range(0, packed_bytes.size(), 3):
		if i + 2 < packed_bytes.size():
			var r: float = packed_bytes[i] / 255.0
			var g: float = packed_bytes[i + 1] / 255.0
			var b: float = packed_bytes[i + 2] / 255.0
			_leds_array.append(Color(r, g, b))
	refresh_leds_texture()


func set_leds_from_packed_byte_array_grayscale(packed_bytes: PackedByteArray) -> void:
	_leds_array.clear()
	for byte_value in packed_bytes:
		var value: float = byte_value / 255.0
		_leds_array.append(
			_no_light_color if byte_value == 0
			else _min_light_color.lerp(_max_light_color, value)
		)
	refresh_leds_texture()


func set_leds_from_packed_byte_array_on_off_bit(packed_bytes: PackedByteArray) -> void:
	_leds_array.clear()
	for i in range(packed_bytes.size()):
		for bit in range(8):
			if _leds_array.size() >= LEDS_COUNT:
				break
			var value: bool = ((packed_bytes[i] >> (7 - bit)) & 1) != 0
			_leds_array.append(_max_light_color if value else _no_light_color)
	refresh_leds_texture()


func refresh_leds_texture() -> void:
	while _leds_array.size() < LEDS_COUNT:
		_leds_array.append(_no_light_color)
	if _leds_array.size() > LEDS_COUNT:
		_leds_array.resize(LEDS_COUNT)

	var image: Image = Image.create_empty(
		LEDS_COLUMNS, LEDS_ROWS, false, Image.FORMAT_RGBA8
	)
	for y in range(LEDS_ROWS):
		for x in range(LEDS_COLUMNS):
			image.set_pixel(x, y, _leds_array[y * LEDS_COLUMNS + x])

	if _texture:
		_texture.update(image)
	else:
		_texture = ImageTexture.create_from_image(image)

	if _mesh_to_affect:
		if not _duplicated_material:
			if _material_to_duplicate:
				_duplicated_material = _material_to_duplicate.duplicate() as StandardMaterial3D
			else:
				_duplicated_material = StandardMaterial3D.new()

		_duplicated_material.albedo_color = Color.WHITE
		_duplicated_material.albedo_texture = _texture
		_duplicated_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		_duplicated_material.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
		_mesh_to_affect.set_material_override(_duplicated_material)

	on_texture_updated.emit(_texture)


func set_leds_from_text_image(text: String) -> void:
	text = text.replace("\n", "").replace("\r", "").replace("\t", "").replace(" ", "").to_lower()
	var colors: Array[Color] = []
	colors.resize(LEDS_COUNT)

	for i in range(LEDS_COUNT):
		if i >= text.length():
			colors[i] = _no_light_color
			continue

		var c: String = text[i]
		match c:
			"_", "0":
				colors[i] = _no_light_color
			"r":
				colors[i] = Color("#ff0000")
			"g":
				colors[i] = Color("#00ff00")
			"b":
				colors[i] = Color("#0000ff")
			"y":
				colors[i] = Color("#ffff00")
			"c":
				colors[i] = Color("#00ffff")
			"p":
				colors[i] = Color("#ff00ff")
			"w":
				colors[i] = Color.WHITE
			"1", "2", "3", "4", "5", "6", "7", "8", "9":
				var brightness: float = int(c) / 9.0
				colors[i] = Color(brightness, brightness, brightness)
			"?":
				colors[i] = Color(randf(), randf(), randf())
			_:
				colors[i] = _no_light_color

	set_array_with_colors(colors)


func is_digit_0_to_9(c: String) -> bool:
	return c.length() == 1 and c >= "0" and c <= "9"

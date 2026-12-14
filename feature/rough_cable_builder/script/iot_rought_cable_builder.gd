@tool
class_name IotFacade3dRoughtCableBuilder
extends MeshInstance3D


@export var _path_points: Array[Node3D] = []
@export var _cable_in_millimeters: float =1
@export var _bend_in_millimeters: float = 0.0
@export var _cable_color: Color = Color(1, 0,0)
@export var _default_standard_material: StandardMaterial3D
@export_tool_button("Regenerate Mesh", "Reload")
var _regenerate_mesh_action = regenerate_mesh_for_mesh_instance
@export_tool_button("Use Child Nodes as Path", "Node")
var _populate_path_points_action: Callable = Callable(self, "set_path_points_from_children")
var _editor_mesh_signature := ""


func _ready() -> void:
	_ensure_default_material()


func _ensure_default_material() -> void:
	if _default_standard_material == null:
		_default_standard_material = StandardMaterial3D.new()
		_default_standard_material.albedo_color = _cable_color
	_default_standard_material.cull_mode = BaseMaterial3D.CULL_DISABLED


func set_path_points_from_children() -> void:
	var child_path_points: Array[Node3D] = []
	for child in get_children():
		var child_node := child as Node3D
		if child_node != null:
			child_path_points.append(child_node)
	_path_points = child_path_points
	notify_property_list_changed()
	_editor_mesh_signature = ""
	regenerate_mesh_for_mesh_instance()


func _process(_delta: float) -> void:
	if not Engine.is_editor_hint():
		return

	var mesh_signature := str(_cable_in_millimeters, _bend_in_millimeters,
		_cable_color, _path_points.size())
	for point in _path_points:
		if is_instance_valid(point):
			mesh_signature += str(point.global_position)
		else:
			mesh_signature += "null"

	if mesh_signature == _editor_mesh_signature:
		return
	_editor_mesh_signature = mesh_signature
	regenerate_mesh_for_mesh_instance()

func regenerate_mesh_for_mesh_instance() -> void:
	if self == null:
		return

	_ensure_default_material()
	var mesh = ArrayMesh.new()
	self.material_override = _default_standard_material
	self.mesh = mesh

	if _path_points.size() < 2 or _cable_in_millimeters <= 0.0:
		return

	var vertices := PackedVector3Array()
	var normals := PackedVector3Array()
	var uvs := PackedVector2Array()
	var colors := PackedColorArray()
	var indices := PackedInt32Array()
	var radius := _cable_in_millimeters / 2000.0
	var local_path_points := PackedVector3Array()
	for point in _path_points:
		local_path_points.append(to_local(point.global_position))

	if _bend_in_millimeters > 0.0 and local_path_points.size() > 2:
		var bent_path_points := PackedVector3Array()
		bent_path_points.append(local_path_points[0])
		for point_index in range(1, local_path_points.size() - 1):
			var point := local_path_points[point_index]
			var incoming := point - local_path_points[point_index - 1]
			var outgoing := local_path_points[point_index + 1] - point
			var incoming_length := incoming.length()
			var outgoing_length := outgoing.length()
			if incoming_length <= 0.000001 or outgoing_length <= 0.000001:
				bent_path_points.append(point)
				continue

			var bend_distance := min(_bend_in_millimeters / 1000.0,
				min(incoming_length, outgoing_length) * 0.49)
			bent_path_points.append(point - incoming.normalized() * bend_distance)
			bent_path_points.append(point + outgoing.normalized() * bend_distance)
		bent_path_points.append(local_path_points[local_path_points.size() - 1])
		local_path_points = bent_path_points

	var rings := []
	var previous_side := Vector3.ZERO
	var previous_direction := Vector3.ZERO
	for point_index in range(local_path_points.size()):
		var point := local_path_points[point_index]
		var direction: Vector3
		if point_index == 0:
			direction = local_path_points[1] - point
		elif point_index == local_path_points.size() - 1:
			direction = point - local_path_points[point_index - 1]
		else:
			direction = local_path_points[point_index + 1] - local_path_points[point_index - 1]
		if direction.length_squared() <= 0.000001:
			direction = Vector3.FORWARD
		direction = direction.normalized()
		var side: Vector3
		if point_index == 0:
			var reference := Vector3.UP
			if abs(direction.dot(reference)) > 0.99:
				reference = Vector3.RIGHT
			side = direction.cross(reference).normalized()
		else:
			var direction_dot := clamp(previous_direction.dot(direction), -1.0, 1.0)
			if direction_dot < -0.999999:
				side = Quaternion(previous_side, PI) * previous_side
			else:
				side = Quaternion(previous_direction, direction) * previous_side
			side = (side - direction * side.dot(direction)).normalized()
		var up := side.cross(direction).normalized()
		previous_side = side
		previous_direction = direction
		var ring := PackedVector3Array()
		for side_index in range(6):
			var angle := TAU * float(side_index) / 6.0
			var radial := side * cos(angle) + up * sin(angle)
			ring.append(point + radial * radius)
		rings.append(ring)

	for point_index in range(rings.size() - 1):
		var start_ring: PackedVector3Array = rings[point_index]
		var end_ring: PackedVector3Array = rings[point_index + 1]

		for side_index in range(6):
			var next_side_index := (side_index + 1) % 6

			_add_quad(vertices, normals, indices,
				start_ring[side_index], end_ring[side_index],
				end_ring[next_side_index], start_ring[next_side_index],
				Vector2(float(side_index) / 6.0, 1.0),
				Vector2(float(side_index) / 6.0, 0.0),
				Vector2(float(side_index + 1) / 6.0, 0.0),
				Vector2(float(side_index + 1) / 6.0, 1.0), uvs, colors)

	var first_direction := (local_path_points[1] - local_path_points[0]).normalized()
	var last_index := local_path_points.size() - 1
	var last_direction := (local_path_points[last_index] -
		local_path_points[last_index - 1]).normalized()
	for side_index in range(6):
		var next_side_index := (side_index + 1) % 6
		_add_triangle(vertices, normals, indices,
			local_path_points[0], rings[0][side_index], rings[0][next_side_index],
			-first_direction,
			Vector2(0.5, 0.5), Vector2(float(side_index) / 6.0, 0.5),
			Vector2(float(next_side_index) / 6.0, 0.5), uvs, colors)
		_add_triangle(vertices, normals, indices,
			local_path_points[last_index], rings[last_index][next_side_index],
			rings[last_index][side_index], last_direction,
			Vector2(0.5, 0.5), Vector2(float(next_side_index) / 6.0, 0.5),
			Vector2(float(side_index) / 6.0, 0.5), uvs, colors)

	if indices.is_empty():
		return

	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_TEX_UV] = uvs
	arrays[Mesh.ARRAY_COLOR] = colors
	arrays[Mesh.ARRAY_INDEX] = indices
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)


func _add_quad(vertices: PackedVector3Array, normals: PackedVector3Array,
		indices: PackedInt32Array, first: Vector3, second: Vector3,
		third: Vector3, fourth: Vector3, first_uv: Vector2,
		second_uv: Vector2, third_uv: Vector2, fourth_uv: Vector2,
		uvs: PackedVector2Array, colors: PackedColorArray) -> void:
	var normal := (second - first).cross(third - first).normalized()
	_add_triangle(vertices, normals, indices, first, second, third, normal,
		first_uv, second_uv, third_uv, uvs, colors)
	_add_triangle(vertices, normals, indices, first, third, fourth, normal,
		first_uv, third_uv, fourth_uv, uvs, colors)


func _add_triangle(vertices: PackedVector3Array, normals: PackedVector3Array,
		indices: PackedInt32Array, first: Vector3, second: Vector3,
		third: Vector3, normal: Vector3, first_uv: Vector2,
		second_uv: Vector2, third_uv: Vector2, uvs: PackedVector2Array,
		colors: PackedColorArray) -> void:
	var vertex_index := vertices.size()
	vertices.append(first)
	vertices.append(second)
	vertices.append(third)
	normals.append(-normal)
	normals.append(-normal)
	normals.append(-normal)
	uvs.append(first_uv)
	uvs.append(second_uv)
	uvs.append(third_uv)
	colors.append(_cable_color)
	colors.append(_cable_color)
	colors.append(_cable_color)
	indices.append(vertex_index)
	indices.append(vertex_index + 2)
	indices.append(vertex_index + 1)

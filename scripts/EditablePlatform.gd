@tool
class_name EditablePlatform
extends StaticBody3D
## Платформа с настраиваемой формой. Выберите её в дереве сцены и меняйте
## параметры в инспекторе: размер по X/Z, толщину, форму (брусок или круг),
## материалы и нижнюю окантовку. Геометрия и коллизия обновляются сразу,
## в том числе прямо в редакторе.

enum ShapeType { BOX, CYLINDER }

@export var shape_type: ShapeType = ShapeType.BOX:
	set(value):
		if shape_type == value:
			return
		shape_type = value
		_apply()

## Размер площадки по X (ширина).
@export_range(0.2, 100.0, 0.1, "or_greater") var size_x: float = 3.4:
	set(value):
		value = maxf(value, 0.2)
		if is_equal_approx(size_x, value):
			return
		size_x = value
		_apply()

## Размер площадки по Z (глубина).
@export_range(0.2, 100.0, 0.1, "or_greater") var size_z: float = 3.4:
	set(value):
		value = maxf(value, 0.2)
		if is_equal_approx(size_z, value):
			return
		size_z = value
		_apply()

## Толщина плиты по Y.
@export_range(0.05, 20.0, 0.05, "or_greater") var thickness: float = 0.5:
	set(value):
		value = maxf(value, 0.05)
		if is_equal_approx(thickness, value):
			return
		thickness = value
		_apply()

## Текстура верхней плиты.
@export var deck_material: Material = preload("res://resources/wood_material.tres"):
	set(value):
		if deck_material == value:
			return
		deck_material = value
		_apply()

## Текстура нижней окантовки.
@export var trim_material: Material = preload("res://resources/trim_material.tres"):
	set(value):
		if trim_material == value:
			return
		trim_material = value
		_apply()

## Показывать ли нижнюю окантовку (Beam).
@export var show_trim: bool = true:
	set(value):
		if show_trim == value:
			return
		show_trim = value
		_apply()

func _ready() -> void:
	_apply()

func _apply() -> void:
	if not is_node_ready():
		return
	var deck := get_node_or_null("Deck") as MeshInstance3D
	var beam := get_node_or_null("Beam") as MeshInstance3D
	var col := get_node_or_null("CollisionShape3D") as CollisionShape3D
	if deck == null or beam == null or col == null:
		return

	var sx := maxf(size_x, 0.2)
	var sz := maxf(size_z, 0.2)
	var t := maxf(thickness, 0.05)
	var beam_h := maxf(t * 0.6, 0.1)
	var beam_y := -(t + beam_h) * 0.5 + 0.05

	if shape_type == ShapeType.CYLINDER:
		_apply_cylinder(deck, beam, col, sx, sz, t, beam_h)
	else:
		_apply_box(deck, beam, col, sx, sz, t, beam_h)

	if not beam.position.is_equal_approx(Vector3(0.0, beam_y, 0.0)):
		beam.position = Vector3(0.0, beam_y, 0.0)
	if beam.visible != show_trim:
		beam.visible = show_trim

func _apply_box(deck: MeshInstance3D, beam: MeshInstance3D,
		col: CollisionShape3D, sx: float, sz: float, t: float, beam_h: float) -> void:
	var shape_size := Vector3(sx, t, sz)
	var box_shape := col.shape as BoxShape3D
	if box_shape == null:
		box_shape = BoxShape3D.new()
		box_shape.resource_local_to_scene = true
		box_shape.size = shape_size
		col.shape = box_shape
	elif box_shape.size != shape_size:
		box_shape.size = shape_size

	_apply_box_mesh(deck, shape_size, deck_material)
	_apply_box_mesh(beam, Vector3(maxf(sx - 0.8, 0.2), beam_h, maxf(sz - 0.8, 0.2)),
		trim_material)

func _apply_box_mesh(node: MeshInstance3D, target_size: Vector3, material: Material) -> void:
	var box_mesh := node.mesh as BoxMesh
	if box_mesh == null:
		box_mesh = BoxMesh.new()
		box_mesh.resource_local_to_scene = true
		box_mesh.size = target_size
		box_mesh.material = material
		node.mesh = box_mesh
		return
	if box_mesh.size != target_size:
		box_mesh.size = target_size
	if box_mesh.material != material:
		box_mesh.material = material

func _apply_cylinder(deck: MeshInstance3D, beam: MeshInstance3D,
		col: CollisionShape3D, sx: float, sz: float, t: float, beam_h: float) -> void:
	var radius := minf(sx, sz) * 0.5
	var cyl_shape := col.shape as CylinderShape3D
	if cyl_shape == null:
		cyl_shape = CylinderShape3D.new()
		cyl_shape.resource_local_to_scene = true
		cyl_shape.radius = radius
		cyl_shape.height = t
		col.shape = cyl_shape
	else:
		if not is_equal_approx(cyl_shape.radius, radius):
			cyl_shape.radius = radius
		if not is_equal_approx(cyl_shape.height, t):
			cyl_shape.height = t

	_apply_cylinder_mesh(deck, radius, t, deck_material)
	_apply_cylinder_mesh(beam, maxf(radius - 0.4, 0.1), beam_h, trim_material)

func _apply_cylinder_mesh(node: MeshInstance3D, radius: float, height: float,
		material: Material) -> void:
	var cyl_mesh := node.mesh as CylinderMesh
	if cyl_mesh == null:
		cyl_mesh = CylinderMesh.new()
		cyl_mesh.resource_local_to_scene = true
		cyl_mesh.top_radius = radius
		cyl_mesh.bottom_radius = radius
		cyl_mesh.height = height
		cyl_mesh.radial_segments = 24
		cyl_mesh.rings = 1
		cyl_mesh.material = material
		node.mesh = cyl_mesh
		return
	if not is_equal_approx(cyl_mesh.top_radius, radius):
		cyl_mesh.top_radius = radius
	if not is_equal_approx(cyl_mesh.bottom_radius, radius):
		cyl_mesh.bottom_radius = radius
	if not is_equal_approx(cyl_mesh.height, height):
		cyl_mesh.height = height
	if cyl_mesh.radial_segments != 24:
		cyl_mesh.radial_segments = 24
	if cyl_mesh.rings != 1:
		cyl_mesh.rings = 1
	if cyl_mesh.material != material:
		cyl_mesh.material = material

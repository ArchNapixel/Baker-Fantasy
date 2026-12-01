extends Node3D

const CUSTOMER_DELAY = 3.0
const Customer = preload("res://customer.gd")
const FarmPlot = preload("res://farm_plot.gd")
const Mill = preload("res://mill.gd")
const Pause = preload("res://pause.gd")
const Save = preload("res://save.gd")

var grass_mm: MultiMesh
var grass_cells := {} # Vector2i 1x1m cell -> indices of the grass blades in it
var plots := {} # Vector2i cell -> farm plot

# Village layout (the world itself is 1km x 1km, see Ground in main.tscn)
const VILLAGE_HALF = 30.0 # grass grows in a 60x60m area around the village
const PLAZA_HALF = 7.0 # dirt square in the middle
const ROAD_Z = -2.0 # road runs east from the plaza; customers walk along it
const ROAD_END = 30.0
const ROAD_HALF_WIDTH = 1.5

# ponytail: grass only around the village, the full 1km² would be millions of blades.
# Upgrade path: grass chunks that follow the player.
const GRASS_COUNT = 80000

const PLASTER = Color(0.85, 0.8, 0.65)
const STONE = Color(0.55, 0.55, 0.55)
const THATCH = Color(0.6, 0.5, 0.25)
const RED_TILES = Color(0.55, 0.2, 0.15)
const SLATE = Color(0.25, 0.25, 0.3)
const DIRT = Color(0.45, 0.35, 0.22)
const DARK_WOOD = Color(0.3, 0.18, 0.1)

# Bends each blade sideways, more at the tip, in a wave that rolls across the field.
const GRASS_SHADER = """
shader_type spatial;
uniform float strength = 0.3;
uniform float speed = 1.5;

void vertex() {
	vec3 root = MODEL_MATRIX[3].xyz;
	float bend = VERTEX.y + 0.175; // 0 at the base, max at the tip
	float wave = sin(TIME * speed + root.x * 0.5 + root.z * 0.3)
		+ 0.3 * sin(TIME * speed * 2.3 + root.z);
	vec3 world_offset = vec3(wave * strength * bend, 0.0, 0.0);
	VERTEX += inverse(mat3(MODEL_MATRIX)) * world_offset; // same wind direction for every blade
}

void fragment() {
	ALBEDO = COLOR.rgb; // per-blade color from the multimesh
	NORMAL = (VIEW_MATRIX * vec4(0.0, 1.0, 0.0, 0.0)).xyz; // light blades like the ground, no black sides
}
"""


func _ready() -> void:
	_build_village()
	_spawn_grass()
	_spawn_customer()
	var mill := Mill.new()
	mill.position = Vector3(-2.5, 0, -4) # next to the oven
	add_child(mill)
	var pause_layer := CanvasLayer.new()
	pause_layer.layer = 10 # above the HUD
	pause_layer.add_child(Pause.new())
	add_child(pause_layer)
	_load_game()


# ponytail: bread on the ground and bakes/grinds in progress aren't saved, they're lost on quit
func save_game() -> void:
	Save.write({
		"player": $Player.get_state(),
		"plots": plots.keys().map(func(c): return [c.x, c.y, plots[c].growth]),
	})


func _load_game() -> void:
	var data := Save.read()
	if data.is_empty():
		return
	$Player.set_state(data.player)
	for p in data.plots:
		var cell := Vector2i(int(p[0]), int(p[1]))
		till(cell)
		plots[cell].set_growth(p[2])


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST: # closing the window
		save_game()


# ponytail: only checks the cell center, so a plot can overlap a building wall or the road edge by half a meter
func can_till(cell: Vector2i) -> bool:
	return absf(cell.x) < VILLAGE_HALF and absf(cell.y) < VILLAGE_HALF \
		and not _is_paved(cell.x, cell.y) and not plots.has(cell)


func till(cell: Vector2i) -> void:
	var plot := FarmPlot.new()
	plot.position = Vector3(cell.x, 0, cell.y)
	add_child(plot)
	plots[cell] = plot
	for i in grass_cells.get(cell, []): # hide the grass under the plot
		grass_mm.set_instance_transform(i, Transform3D(Basis(), Vector3(0, -10, 0)))


func _build_village() -> void:
	# plaza and east road
	_add_mesh(self, BoxMesh.new(), Vector3(PLAZA_HALF * 2, 0.02, PLAZA_HALF * 2), Vector3(0, 0.01, 0), DIRT)
	_add_mesh(self, BoxMesh.new(), Vector3(ROAD_END - PLAZA_HALF, 0.02, ROAD_HALF_WIDTH * 2),
		Vector3((PLAZA_HALF + ROAD_END) / 2, 0.01, ROAD_Z), DIRT)

	_add_building("Bakery", Vector3(0, 0, -10), Vector3(8, 4, 6), PLASTER, RED_TILES)
	_add_building("Inn", Vector3(-14, 0, -2), Vector3(10, 6, 8), PLASTER, RED_TILES)
	_add_building("Town Hall", Vector3(0, 0, 16), Vector3(12, 8, 10), STONE, SLATE)
	for pos in [Vector3(-14, 0, -16), Vector3(14, 0, -14), Vector3(-14, 0, 14),
			Vector3(14, 0, 14), Vector3(24, 0, -10), Vector3(24, 0, 6)]:
		_add_building("", pos, Vector3(6, 4, 6), PLASTER, THATCH)


# Box walls, a gabled roof, a door and an optional sign. Always faces the plaza.
func _add_building(sign_text: String, pos: Vector3, size: Vector3, wall: Color, roof: Color) -> void:
	var b := StaticBody3D.new()
	b.position = pos
	b.rotation.y = atan2(-pos.x, -pos.z)

	_add_mesh(b, BoxMesh.new(), size, Vector3(0, size.y / 2, 0), wall)
	var roof_height := size.y * 0.6
	_add_mesh(b, PrismMesh.new(), Vector3(size.x + 0.6, roof_height, size.z + 0.6),
		Vector3(0, size.y + roof_height / 2, 0), roof)
	_add_mesh(b, BoxMesh.new(), Vector3(1.2, 2.2, 0.1), Vector3(0, 1.1, size.z / 2), DARK_WOOD)

	var shape := CollisionShape3D.new()
	shape.shape = BoxShape3D.new()
	shape.shape.size = size
	shape.position.y = size.y / 2
	b.add_child(shape)

	if sign_text:
		var label := Label3D.new()
		label.text = sign_text
		label.font_size = 64
		label.modulate = Color(0.2, 0.12, 0.05)
		label.outline_modulate = Color(0.9, 0.8, 0.6)
		label.position = Vector3(0, 2.9, size.z / 2 + 0.05)
		b.add_child(label)

	add_child(b)


# mesh is a BoxMesh or PrismMesh (both have .size)
func _add_mesh(parent: Node, mesh, size: Vector3, pos: Vector3, color: Color) -> void:
	mesh.size = size
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mesh.material = mat
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.position = pos
	parent.add_child(mi)


func _is_paved(x: float, z: float) -> bool:
	var on_plaza := absf(x) < PLAZA_HALF and absf(z) < PLAZA_HALF
	var on_road := x > 0 and x < ROAD_END and absf(z - ROAD_Z) < ROAD_HALF_WIDTH
	return on_plaza or on_road


# One customer at a time: when one leaves, the next arrives after a short wait.
func _spawn_customer() -> void:
	var customer := Customer.new()
	customer.tree_exited.connect(_on_customer_left)
	add_child(customer)


func _on_customer_left() -> void:
	if is_queued_for_deletion() or not is_inside_tree():
		return
	await get_tree().create_timer(CUSTOMER_DELAY, false).timeout
	_spawn_customer()


func _spawn_grass() -> void:
	var blade := PrismMesh.new()
	blade.size = Vector3(0.1, 0.35, 0.02)
	var mat := ShaderMaterial.new()
	mat.shader = Shader.new()
	mat.shader.code = GRASS_SHADER
	blade.material = mat

	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_colors = true
	mm.mesh = blade
	mm.instance_count = GRASS_COUNT
	for i in GRASS_COUNT:
		var x := randf_range(-VILLAGE_HALF, VILLAGE_HALF)
		var z := randf_range(-VILLAGE_HALF, VILLAGE_HALF)
		while _is_paved(x, z): # no grass on the plaza or road
			x = randf_range(-VILLAGE_HALF, VILLAGE_HALF)
			z = randf_range(-VILLAGE_HALF, VILLAGE_HALF)
		var h := randf_range(0.6, 1.4)
		var b := Basis(Vector3.UP, randf() * TAU).scaled(Vector3(1, h, 1))
		mm.set_instance_transform(i, Transform3D(b, Vector3(x, 0.175 * h, z)))
		mm.set_instance_color(i, Color(0.35, 0.65, 0.25).darkened(randf() * 0.35))
		grass_cells.get_or_add(Vector2i(roundi(x), roundi(z)), []).append(i)
	grass_mm = mm

	var grass := MultiMeshInstance3D.new()
	grass.multimesh = mm
	grass.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF # ponytail: no shadows for perf, enable if you want them
	add_child(grass)

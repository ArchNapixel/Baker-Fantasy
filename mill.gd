extends StaticBody3D

const GRIND_TIME = 2.0
const STONE = Color(0.6, 0.58, 0.55)

var grinding := false
var top := Node3D.new() # upper stone + handle, spins while grinding


func _init() -> void:
	var base := CylinderMesh.new()
	base.top_radius = 0.5
	base.bottom_radius = 0.55
	base.height = 0.6
	_add_visual(self, base, Vector3(0, 0.3, 0))

	var stone := CylinderMesh.new()
	stone.top_radius = 0.45
	stone.bottom_radius = 0.45
	stone.height = 0.2
	top.position.y = 0.7
	_add_visual(top, stone, Vector3.ZERO)
	var handle := BoxMesh.new()
	handle.size = Vector3(0.08, 0.3, 0.08)
	_add_visual(top, handle, Vector3(0.35, 0.25, 0))
	add_child(top)

	var shape := CollisionShape3D.new()
	shape.shape = CylinderShape3D.new()
	shape.shape.radius = 0.55
	shape.shape.height = 0.8
	shape.position.y = 0.4
	add_child(shape)


func _add_visual(parent: Node, mesh: PrimitiveMesh, pos: Vector3) -> void:
	mesh.material = StandardMaterial3D.new()
	mesh.material.albedo_color = STONE
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.position = pos
	parent.add_child(mi)


func _process(delta: float) -> void:
	if grinding:
		top.rotate_y(TAU * delta)


func get_prompt(player: Node) -> String:
	if grinding:
		return "Grinding..."
	return "[E] Grind wheat into flour" if player.has("wheat") else "Need wheat"


func interact(player: Node) -> void:
	if grinding or not player.has("wheat"):
		return
	player.add("wheat", -1)
	grinding = true
	await get_tree().create_timer(GRIND_TIME, false).timeout
	grinding = false
	player.add("flour", 1)

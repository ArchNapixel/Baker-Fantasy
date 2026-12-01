extends StaticBody3D

const GROW_TIME = 30.0 # seconds from seed to ripe wheat
const SOIL = Color(0.3, 0.2, 0.12)
const SPROUT = Color(0.3, 0.6, 0.2)
const RIPE = Color(0.9, 0.75, 0.3)

var growth := -1.0 # -1 = empty, 0..1 = growing, 1 = ripe
var wheat := MeshInstance3D.new()
var wheat_mat := StandardMaterial3D.new()


func _init() -> void:
	var soil := BoxMesh.new()
	soil.size = Vector3(1, 0.05, 1)
	soil.material = StandardMaterial3D.new()
	soil.material.albedo_color = SOIL
	var soil_visual := MeshInstance3D.new()
	soil_visual.mesh = soil
	soil_visual.position.y = 0.025
	add_child(soil_visual)

	var shape := CollisionShape3D.new()
	shape.shape = BoxShape3D.new()
	shape.shape.size = soil.size
	shape.position.y = 0.025
	add_child(shape)

	# ponytail: wheat is one box that grows taller, swap for a real model later
	var stalks := BoxMesh.new()
	stalks.size = Vector3(0.7, 1, 0.7)
	stalks.material = wheat_mat
	wheat.mesh = stalks
	wheat.visible = false
	add_child(wheat)


func _process(delta: float) -> void:
	if growth >= 0 and growth < 1:
		set_growth(minf(growth + delta / GROW_TIME, 1.0))


# -1 empties the plot; 0..1 shows wheat at that stage. Also used when loading a save.
func set_growth(value: float) -> void:
	growth = value
	wheat.visible = growth >= 0
	if growth < 0:
		return
	var h := lerpf(0.1, 0.8, growth)
	wheat.scale.y = h
	wheat.position.y = 0.05 + h / 2
	wheat_mat.albedo_color = SPROUT.lerp(RIPE, growth)


func get_prompt(player: Node) -> String:
	if growth < 0:
		return "[E] Plant wheat seed" if player.has("seeds") else "Need wheat seeds"
	if growth < 1:
		return "Growing... %d%%" % int(growth * 100)
	return "[E] Harvest wheat"


func interact(player: Node) -> void:
	if growth < 0 and player.has("seeds"):
		player.add("seeds", -1)
		set_growth(0.0)
	elif growth >= 1:
		player.add("wheat", 1)
		player.add("seeds", randi_range(1, 2))
		set_growth(-1.0)

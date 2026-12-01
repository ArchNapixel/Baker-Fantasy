extends RigidBody3D

const SIZE = Vector3(0.3, 0.15, 0.2)


func _init() -> void:
	var mesh := BoxMesh.new()
	mesh.size = SIZE
	mesh.material = StandardMaterial3D.new()
	mesh.material.albedo_color = Color(0.8, 0.55, 0.25)
	var visual := MeshInstance3D.new()
	visual.mesh = mesh
	add_child(visual)

	var shape := CollisionShape3D.new()
	shape.shape = BoxShape3D.new()
	shape.shape.size = SIZE
	add_child(shape)


func get_prompt(_player: Node) -> String:
	return "[E] Pick up bread"


func interact(player: Node) -> void:
	player.bread_count += 1
	queue_free()

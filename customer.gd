extends StaticBody3D

const PRICE = 5
const SPEED = 2.5
const COUNTER = Vector3(3, 0.9, -2) # where they wait to buy
const EDGE = Vector3(30, 0.9, -2) # end of the east road: where they arrive from and leave to

var goal := COUNTER
var bought := false


func _init() -> void:
	var mesh := CapsuleMesh.new()
	mesh.radius = 0.3
	mesh.height = 1.8
	mesh.material = StandardMaterial3D.new()
	mesh.material.albedo_color = Color(randf(), randf(), randf()) # each customer a different color
	var visual := MeshInstance3D.new()
	visual.mesh = mesh
	add_child(visual)

	var shape := CollisionShape3D.new()
	shape.shape = CapsuleShape3D.new()
	shape.shape.radius = 0.3
	shape.shape.height = 1.8
	add_child(shape)
	position = EDGE


func _physics_process(delta: float) -> void:
	position = position.move_toward(goal, SPEED * delta)
	if bought and position.is_equal_approx(goal):
		queue_free()


func _waiting() -> bool:
	return not bought and position.is_equal_approx(COUNTER)


func get_prompt(player: Node) -> String:
	if not _waiting():
		return ""
	if player.bread_count > 0:
		return "[E] Sell bread (%d coins)" % PRICE
	return "\"Got any bread?\""


func interact(player: Node) -> void:
	if _waiting() and player.bread_count > 0:
		player.bread_count -= 1
		player.coins += PRICE
		bought = true
		goal = EDGE

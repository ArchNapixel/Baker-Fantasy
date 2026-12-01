extends StaticBody3D

const BAKE_TIME = 3.0
const Bread = preload("res://bread.gd")

var baking := false

@onready var door_mat: StandardMaterial3D = $Door.mesh.material


func get_prompt(player: Node) -> String:
	if baking:
		return "Baking..."
	return "[E] Bake bread" if player.has("flour") else "Need flour"


func interact(player: Node) -> void:
	if baking or not player.has("flour"):
		return
	player.add("flour", -1)
	baking = true
	door_mat.emission_enabled = true # door glows while baking
	await get_tree().create_timer(BAKE_TIME, false).timeout
	door_mat.emission_enabled = false
	baking = false
	_spawn_bread()


func _spawn_bread() -> void:
	var bread := Bread.new()
	get_parent().add_child(bread)
	# pop out of the door
	bread.global_position = global_transform * Vector3(0, 0.1, 0.8)
	bread.linear_velocity = global_basis.z * 2.0 + Vector3.UP * 2.0

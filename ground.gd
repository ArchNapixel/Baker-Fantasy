extends CSGBox3D

# Look at grass and press E to till a 1x1m plot. Main decides where tilling is allowed.


func _cell(player: Node) -> Vector2i:
	var p: Vector3 = player.ray.get_collision_point()
	return Vector2i(roundi(p.x), roundi(p.z))


func get_prompt(player: Node) -> String:
	return "[E] Till soil" if get_parent().can_till(_cell(player)) else ""


func interact(player: Node) -> void:
	var cell := _cell(player)
	if get_parent().can_till(cell):
		get_parent().till(cell)

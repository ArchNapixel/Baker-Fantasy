extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const MOUSE_SENS = 0.002

@onready var camera: Camera3D = $Camera3D
@onready var ray: RayCast3D = $Camera3D/RayCast3D
@onready var prompt: Label = $HUD/Prompt
@onready var stats_label: Label = $HUD/Stats

var items := {"seeds": 5, "wheat": 0, "flour": 0, "bread": 0, "coins": 0}


func add(item: String, amount: int) -> void:
	items[item] += amount
	_update_stats()


func has(item: String) -> bool:
	return items[item] > 0


func get_state() -> Dictionary:
	return {"items": items, "position": [position.x, position.y, position.z],
		"yaw": rotation.y, "pitch": camera.rotation.x}


func set_state(state: Dictionary) -> void:
	for k in items: # only items the game knows; JSON numbers load as floats
		items[k] = int(state.items.get(k, items[k]))
	var p: Array = state.position
	position = Vector3(p[0], p[1], p[2])
	rotation.y = state.yaw
	camera.rotation.x = state.pitch
	_update_stats()


func _update_stats() -> void:
	stats_label.text = "   ".join(items.keys().map(func(k): return "%s %d" % [k.capitalize(), items[k]]))


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	ray.add_exception(self)
	_update_stats()


# Whatever we're looking at, if it can be interacted with.
func _target() -> Object:
	var hit := ray.get_collider()
	return hit if hit and hit.has_method("interact") else null


func _process(_delta: float) -> void:
	var target := _target()
	prompt.text = target.get_prompt(self) if target else ""


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_E:
		var target := _target()
		if target:
			target.interact(self)
	elif event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * MOUSE_SENS)
		camera.rotate_x(-event.relative.y * MOUSE_SENS)
		camera.rotation.x = clamp(camera.rotation.x, -PI / 2, PI / 2)


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_physical_key_pressed(KEY_SPACE) and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# ponytail: hardcoded WASD, move to Input Map actions when you want rebinding/gamepad
	var input := Vector2(
		float(Input.is_physical_key_pressed(KEY_D)) - float(Input.is_physical_key_pressed(KEY_A)),
		float(Input.is_physical_key_pressed(KEY_S)) - float(Input.is_physical_key_pressed(KEY_W)))
	var dir := (transform.basis * Vector3(input.x, 0, input.y)).normalized()
	velocity.x = dir.x * SPEED
	velocity.z = dir.z * SPEED
	move_and_slide()

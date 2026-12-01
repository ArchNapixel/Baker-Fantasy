extends "res://menu.gd"

# In-game pause overlay: Esc toggles it. Shares the settings page and layout helpers with the main menu.


var save_button: Button


func _init() -> void:
	background = Color(0, 0, 0, 0.6)
	process_mode = PROCESS_MODE_ALWAYS # keeps working while the rest of the game is paused
	visible = false


func _build_pages() -> void:
	var main := _add_page("main")
	_add_title(main, "Paused")
	_add_button(main, "Resume", toggle)
	save_button = _add_button(main, "Save", _save)
	_add_button(main, "Settings", _show.bind("settings"))
	_add_button(main, "Quit to Menu", _quit)
	_add_settings_page()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		toggle()
		get_viewport().set_input_as_handled()


func toggle() -> void:
	visible = not visible
	get_tree().paused = visible
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if visible else Input.MOUSE_MODE_CAPTURED
	if visible:
		_show("main")


func _save() -> void:
	get_tree().current_scene.save_game()
	save_button.text = "Saved!"
	await get_tree().create_timer(1.5).timeout # this timer runs while paused
	save_button.text = "Save"


func _quit() -> void:
	get_tree().current_scene.save_game()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://menu.tscn")

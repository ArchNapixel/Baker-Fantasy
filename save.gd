extends RefCounted

# One save file. main.gd decides what goes in it.

const PATH = "user://save.json"


static func exists() -> bool:
	return FileAccess.file_exists(PATH)


static func write(data: Dictionary) -> void:
	var f := FileAccess.open(PATH, FileAccess.WRITE)
	if not f:
		push_error("Could not save game: %s" % error_string(FileAccess.get_open_error()))
		return
	f.store_string(JSON.stringify(data, "\t"))


# Empty dictionary when there's no save or it's unreadable.
static func read() -> Dictionary:
	var f := FileAccess.open(PATH, FileAccess.READ)
	if not f:
		return {}
	var data = JSON.parse_string(f.get_as_text())
	return data if data is Dictionary else {}


static func delete() -> void:
	DirAccess.remove_absolute(ProjectSettings.globalize_path(PATH))

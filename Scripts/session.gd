extends Node

const SAVE_PATH = "user://save.json"
const DEFAULT_STATS = {
	"money": 0,
	"oxygen_level": 0,
	"hull_level": 0,
	"trunk_level": 0,
	"tools_level": 0,
	"trunk": [],
	"journal": []
}

var stats: Dictionary

func save_progress():
	var file = FileAccess.open(Session.SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(stats))
	else:
		print("can't opetn the save file")
	file.close()
	
func load_progress():
	var file = FileAccess.open(Session.SAVE_PATH, FileAccess.READ)
	if file:
		stats = JSON.parse_string(file.get_as_text())
	else:
		set_default_stats()
		print("can't open the save file")
	file.close()

func set_default_stats():
	stats = DEFAULT_STATS.duplicate_deep()
	
func is_save_available() -> bool:
	return FileAccess.file_exists(SAVE_PATH)

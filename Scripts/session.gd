extends Node

const SAVE_PATH = "user://save.json"
const DEFAULT_STATS = {
	"money": 0,
	"oxygen_supply_level": 1,
	"hull_level": 1,
	"trunk_level": 1,
	"tools_level": 1,
	"trunk": [],
	"journal": []
}

var stats = {
	"money": 0,
	"oxygen_supply_level": 1,
	"hull_level": 1,
	"trunk_level": 1,
	"tools_level": 1,
	"trunk": [],
	"journal": []
}

func save_progress():
	var file = FileAccess.open(Session.SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(stats))
	else:
		print("can't opetn the save file")
	file.close()
	
func load_progress():
	var file = FileAccess.open(Session.SAVE_PATH, FileAccess.WRITE)
	if file:
		stats = JSON.parse_string(file.get_as_text())
	else:
		print("can't open the save file")
	file.close()

func set_default_stats():
	stats = DEFAULT_STATS
	
func is_save_available() -> bool:
	return FileAccess.file_exists(SAVE_PATH)

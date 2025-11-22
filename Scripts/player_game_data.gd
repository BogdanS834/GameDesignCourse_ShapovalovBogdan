extends Node

var session = {
	"money": 0,
	"trunk_max_capacity": 300,
	"trunk_capacity": 0,
 	"upagrades": {
		"oxygen_supply_level": 1,
		"hull_level": 1,
		"trunk_level": 1,
		"tools_level": 1
	},
	"trunk": [],
	"journal": []
}
# TODO check if there is a valid session save at the given file path  
func is_session_save_exist(save_file_path) -> bool: return true

func load_session(save_file_path: String) -> bool:
	#TODO додати перевірку відкриття файлa
	if FileAccess.file_exists(save_file_path):
		var save_file = FileAccess.open(save_file_path, FileAccess.READ)
		session = JSON.parse_string(save_file.get_as_text())
		save_file.close()
		session_save_exist = true
	else:
		var save_file = FileAccess.open(save_file_path, FileAccess.WRITE)
		save_file.store_string(JSON.stringify(session))
		save_file.close()
		session_save_exist = false
		
	return session_save_exist

func save_session(save_file_path: String):
	var save_file = FileAccess.open(save_file_path, FileAccess.WRITE)
	save_file.store_string(JSON.stringify(session))
	
func add_item_to_trunk (id: String, quality: int, weight: float) -> bool:
	if session["trunk_capacity"] + weight > session["trunk_capacity"]:
		return false
		
	session["trunk"].append({
		"id" : id, 
		"quality": quality, 
		"weight": weight,
	})
	
	session["trunk_capacity"] += weight
	return true
	
#TODO фунція додаж новий запис в журнал, або оновлює його, якщо якість вища за наявну
func add_or_update_journal (id: String, quality: int): pass

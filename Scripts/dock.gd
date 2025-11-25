extends Node2D

const progression_config_path = "res://Sources/progression_cofig.json"


@onready var ui_stats = {
	"hull": {
		"level_label": $UiDockLayer/GUI/VBoxContainer/Hull/LevelLabel,
		"upgrade_button": $UiDockLayer/GUI/VBoxContainer/Hull/UpgradeButton
	},
	"oxygen": {
		"level_label": $UiDockLayer/GUI/VBoxContainer/Oxygen/LevelLabel,
		"upgrade_button": $UiDockLayer/GUI/VBoxContainer/Oxygen/UpgradeButton
	}
}
@onready var money_value_label = $UiDockLayer/GUI/VBoxContainer/Money/ValueLabel

var progression_config: Dictionary


func _update_availability(stat_name: String):
	var upgrade_button = ui_stats[stat_name]["upgrade_button"]
	var level_label = ui_stats[stat_name]["level_label"]
	
	var max_level = len(progression_config[stat_name]) - 1
	var current_level = Session.stats[stat_name + "_level"]
	
	if max_level <= current_level:
		level_label.text = "max"
		upgrade_button.disabled = true
		return
	
	var money = Session.stats["money"]
	var cost = progression_config[stat_name][int(current_level+1)]["cost"] 
	
	level_label.text = str(int(current_level + 1))
	upgrade_button.text = "Upgrade (" + str(int(cost)) + ")"
	
	if money < cost:
		upgrade_button.disabled = true


func _ready() -> void:
	var file = FileAccess.open(progression_config_path, FileAccess.READ)
	if not file:
		print("Failed to load progression config")
		return
	progression_config = JSON.parse_string(file.get_as_text())
	file.close()
		
	money_value_label.text = str(int(Session.stats["money"]))
	_update_availability("hull")
	_update_availability("oxygen")
	


func _on_oxygen_upgrade_button_pressed():
	Session.stats["oxygen_level"] += 1
	Session.stats["money"] -= progression_config["oxygen"][Session.stats["oxygen_level"]]["cost"]
	_update_availability("hull")
	_update_availability("oxygen")
	money_value_label.text = str(int(Session.stats["money"]))
	
		
		
func _on_hull_upgrade_button_pressed():
	Session.stats["hull_level"] += 1
	Session.stats["money"] -= progression_config["hull"][Session.stats["hull_level"]]["cost"]
	_update_availability("hull")
	_update_availability("oxygen")
	money_value_label.text = str(int(Session.stats["money"]))



func _on_to_sea_button_pressed() -> void:
	Session.save_progress()
	SceneTransition.change_scene("res://Scenes/Levels/sea.tscn")


func _on_back_to_main_menu_button_pressed() -> void:
	Session.save_progress()
	SceneTransition.change_scene("res://Scenes/Levels/main_menu.tscn")

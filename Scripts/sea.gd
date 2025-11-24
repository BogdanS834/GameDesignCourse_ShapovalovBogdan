extends Node2D

const PROGRESSION_CONFIG_PATH = "res://Sources/progression_cofig.json"

@onready var UiStatsLayer = $UiStatsLayer
@onready var UiInteractLayer = $UiInteractLayer
@onready var Player = $Player
var oxygen_supply: float
var hull_protection: float
var trunk_capacity: float



func _ready() -> void:
	var file = FileAccess.open(PROGRESSION_CONFIG_PATH, FileAccess.READ)
	if not file:
		print("faild to open the progression config file")
		return
	
	var config = JSON.parse_string(file.get_as_text())
	oxygen_supply = config["oxygen"][Session.stats["oxygen_level"]]["value"]
	hull_protection = config["hull"][Session.stats["hull_level"]]["value"]
	trunk_capacity = config["trunk"][Session.stats["trunk_level"]]["value"]
	
func _process(delta: float) -> void:
	oxygen_supply -= (1 + Player.position.y / hull_protection) * delta
	UiStatsLayer.update_stat("oxygen", oxygen_supply)
	UiStatsLayer.update_stat("depth", Player.position.y)
	
	if Player.position.y < 100:
		UiInteractLayer.enable_action("return_to_dock")
	else:
		UiInteractLayer.enable_action("none")
	
	if oxygen_supply <= 0:
		SceneTransition.change_scene("res://Scenes/Levels/main_menu.tscn")

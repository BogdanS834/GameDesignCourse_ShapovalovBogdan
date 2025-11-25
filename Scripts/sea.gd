extends Node2D

const PROGRESSION_CONFIG_PATH = "res://Sources/progression_cofig.json"

@onready var UiStatsLayer = $UiStatsLayer
@onready var UiInteractLayer = $UiInteractLayer
@onready var UiFishingMiniGame = $UiFishingMiniGame
@onready var Player = $Player

var oxygen_supply: float
var hull_protection: float
var trunk_capacity: float

var earned_money = 0.0


func _ready() -> void:
	var file = FileAccess.open(PROGRESSION_CONFIG_PATH, FileAccess.READ)
	if not file:
		print("faild to open the progression config file")
		return
	
	var config = JSON.parse_string(file.get_as_text())
	file.close()
	
	oxygen_supply = config["oxygen"][Session.stats["oxygen_level"]]["value"]
	hull_protection = config["hull"][Session.stats["hull_level"]]["value"]
	
	
func _process(delta: float) -> void:
	oxygen_supply -= (1 + Player.position.y / hull_protection) * delta
	UiStatsLayer.update_stat("oxygen", oxygen_supply)
	UiStatsLayer.update_stat("depth", Player.position.y)
	UiStatsLayer.update_stat("earned_money", earned_money)

	if oxygen_supply <= 0:
		SceneTransition.change_scene("res://Scenes/Levels/dock.tscn")


func _start_fising_mini_game():
	Player.state = Player.PlayerState.FISHING
	UiFishingMiniGame.start_mini_game()
	await UiFishingMiniGame.finished
	Player.state = Player.PlayerState.SWIMING


func _on_fishing_finished(success: bool):
	if success:
		earned_money += 10 + int(Player.position.y / 50)


func _return_to_dock():
	Session.stats["money"] += earned_money
	SceneTransition.change_scene("res://Scenes/Levels/dock.tscn")

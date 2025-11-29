extends CanvasLayer

signal return_to_dock_button_pressed
signal start_fishing_button_pressed(fishing_spot)

@onready var player: CharacterBody2D = $"../Player"
@onready var player_detection_area: Area2D = $"../Player/DetectionArea"
@onready var interact_buttons = {
	"return_to_dock" = $ReturnToDockButton,
	"start_fishing" = $StartFishingButton
}

func _enable_action(action_name: String):
	for button_name in interact_buttons:
		var button = interact_buttons[button_name]
		
		if button_name == action_name:
			button.disabled = false
			button.visible = true
		else:
			button.disabled = true
			button.visible = false


func _on_start_fishing_button_pressed() -> void:
	start_fishing_button_pressed.emit()


func _on_return_to_dock_button_pressed() -> void:
	return_to_dock_button_pressed.emit()


func _process(delta: float) -> void:
	var overlaping_areas = player_detection_area.get_overlapping_areas()
	var action_to_enable: String
	if player.position.y < 100:
		action_to_enable = "return_to_dock"
		
	for area in overlaping_areas:
		get_class()
		if area.get_parent().name.contains("FishingSpot") and player.state != player.PlayerState.FISHING:
			action_to_enable = "start_fishing"
			break
	
	_enable_action(action_to_enable)

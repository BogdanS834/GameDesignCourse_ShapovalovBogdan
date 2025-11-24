extends CanvasLayer

@onready var interact_buttons = {
	"return_to_dock" = $ReturnToDockButton,
	"start_fishing" = $StartFishingButton
} 
# Called when the node enters the scene tree for the first time.

func enable_action(action_name: String):
	for i in interact_buttons:
		if str(i) == action_name:
			interact_buttons[i].disabled = false
			interact_buttons[i].visible = true
		else:
			interact_buttons[i].disabled = true
			interact_buttons[i].visible = false
			 
		

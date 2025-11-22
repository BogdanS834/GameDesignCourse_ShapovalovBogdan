extends Control

@onready var continue_button: Button = $VBoxContainer2/VBoxContainer/ContinueButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Session.is_save_available():
		continue_button.disabled = false

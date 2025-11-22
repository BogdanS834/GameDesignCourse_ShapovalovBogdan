extends Button

func _on_pressed() -> void:
	Session.save_progress()
	get_tree().quit()

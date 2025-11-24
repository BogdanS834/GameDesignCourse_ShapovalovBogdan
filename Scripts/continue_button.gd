extends Button

func _on_pressed() -> void:

	Session.load_progress()
	SceneTransition.change_scene("res://Scenes/Levels/sea.tscn")

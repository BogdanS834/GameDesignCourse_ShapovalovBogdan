extends Button

func _on_pressed() -> void:

	Session.load_progress()
	get_tree().change_scene_to_file("res://Scenes/Levels/sea.tscn")

extends Button

func _on_pressed() -> void:
	#TODO або покращити перевірку файла або винести це в окрему функцію
	Session.set_default_stats()
	Session.save_progress()
	get_tree().change_scene_to_file("res://Scenes/Levels/sea.tscn")

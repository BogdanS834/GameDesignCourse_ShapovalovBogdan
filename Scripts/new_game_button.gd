extends Button

func _on_pressed() -> void:
	#TODO або покращити перевірку файла або винести це в окрему функцію
	Session.set_default_stats()
	Session.save_progress()
	SceneTransition.change_scene("res://Scenes/Levels/sea.tscn")

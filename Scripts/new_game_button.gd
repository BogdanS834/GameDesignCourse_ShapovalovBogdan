extends Button


func new_game_button_pressed(): 
	#TODO перевірка на наявність вже збережених даних та попередження про їх видалення
	get_tree().change_scene_to_file("res://Scenes/dock.tscn")

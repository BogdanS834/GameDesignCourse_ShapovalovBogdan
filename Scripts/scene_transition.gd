extends CanvasLayer

@onready var animation_player = $AnimationPlayer
func change_scene(scene: String) -> void:
	animation_player.play("scene_fade_out_animation")
	await animation_player.animation_finished
	get_tree().change_scene_to_file(scene)
	animation_player.play("scene_fade_in_animation")
	

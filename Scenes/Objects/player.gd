extends CharacterBody2D


@export var SPEED = 1500.0



func _physics_process(delta: float) -> void:
	
	var direction = Vector2(
		Input.get_axis("ui_left", "ui_right"),
		Input.get_axis("ui_up", "ui_down")
	)	
	if direction:
		velocity = direction * SPEED * delta
	else:
		velocity = Vector2.ZERO

	move_and_slide()

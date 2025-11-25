extends CharacterBody2D


@onready var PlayerSprite = $ColorRect
@export var acceleration: float 
@export var drag: float
@export var max_speed: float

enum PlayerState{
	SWIMING,
	FISHING
}

var state = PlayerState.SWIMING

func _physics_process(delta: float) -> void:
	
	var direction = Vector2(
		Input.get_axis("ui_left", "ui_right"),
		Input.get_axis("ui_up", "ui_down")
	)
	if state == PlayerState.FISHING:
		direction = Vector2.ZERO
		
	if direction:
		velocity += direction * acceleration * delta 
	else:
		velocity = velocity.move_toward(Vector2.ZERO, drag * delta) 
		
	velocity = velocity.limit_length(max_speed)
	rotation = deg_to_rad(velocity.x / max_speed * 30)
	
	move_and_slide()

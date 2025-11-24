extends CanvasLayer

@onready var fishing_bar = $FishingBar
@onready var target = $FishingBar/Target
@onready var cursor = $FishingBar/Cursor
@onready var target_area = $FishingBar/Target/Area2D
@onready var cursor_area = $FishingBar/Cursor/Area2D
@onready var progress_bar = $FishingBar/ProgressBar

@export var cursor_acceleration = 30
@export var cursor_deceleration = 15
@export var target_speed = 500
@export var progress_increment = 0.1
@export var progress_decrement = 0.05

@onready var cursor_max_position = Vector2(fishing_bar.size.x - cursor.size.x * cursor.scale.x, 0)
@onready var target_max_position = Vector2(fishing_bar.size.x - target.size.x * target.scale.x, 0)

signal finished(success: bool)
 
var cursor_velocity = 0.0
var progress = 0.0
var target_desination: Vector2

var playing = false

func _ready():
	start_mini_game()
	pass
	
func start_mini_game():
	cursor.position = Vector2((fishing_bar.size.x - cursor.size.x * cursor.scale.x) / 2, 0)
	target_desination = Vector2.ZERO.lerp(target_max_position, 0.5)
	target.position = target_desination
	progress = 0.5
	
	playing = true

func _end_mini_game(success: bool):
	playing = false
	finished.emit(success)

func _process(delta: float) -> void:
	if not playing:
		return

	var cursor_prev_position = cursor.position.x 
	
	if Input.is_action_pressed("ui_accept"):
		cursor_velocity += cursor_acceleration
	cursor_velocity -= cursor_deceleration
	cursor.position.x += cursor_velocity * delta
	cursor.position = clamp(cursor.position, Vector2.ZERO, cursor_max_position)
	
	if cursor_prev_position == cursor.position.x:
		cursor_velocity = 0
	
	if int(target.position.x) == int(target_desination.x):
		target_desination = (Vector2.ZERO.lerp(target_max_position, randf_range(0, 1)))
	target.position = target.position.move_toward(target_desination, target_speed * delta)
	
	if cursor_area.overlaps_area(target_area):
		progress += progress_increment * delta
	else:
		progress -= progress_decrement * delta
		
	print(progress)
	progress_bar.size.x = fishing_bar.size.x * progress
	if progress >= 1:
		_end_mini_game(true)
	elif progress <= 0:
		_end_mini_game(false)

	

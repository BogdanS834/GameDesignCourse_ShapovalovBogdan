extends CanvasLayer

@onready var oxygen_label = $VBoxContainer/oxygen_label
@onready var depth_label = $VBoxContainer/depth_label
# Called when the node enters the scene tree for the first time.

func update_stat(name: String, value: Variant):
	match name:
		"oxygen":
			oxygen_label.text = str(int(value))
		"depth":
			depth_label.text = str(int(value / 10))

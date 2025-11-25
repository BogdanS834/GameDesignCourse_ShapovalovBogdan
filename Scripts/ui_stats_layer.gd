extends CanvasLayer

@onready var depth_value_label = $VBoxContainer/Depth/ValueLabel
@onready var earned_money_value_label = $VBoxContainer/EarnedMoney/ValueLabel
@onready var oxygen_value_label = $VBoxContainer/Oxygen/ValueLabel


func update_stat(name: String, value: Variant):
	match name:
		"oxygen":
			oxygen_value_label.text = str(int(value))
		"depth":
			depth_value_label.text = str(int(value / 10))
		"earned_money":
			earned_money_value_label.text = (str(int(value)))

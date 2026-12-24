extends Button

class_name ChimpButton

@export var value: int
var clicked = false

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	var new_font_size = size.y * 0.6
	add_theme_font_size_override("font_size", int(new_font_size))
	pass

func show_value() -> void:
	if value > 0:
		text = str(value)

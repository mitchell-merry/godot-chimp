extends Button

class_name ChimpButton

@export var value: int
var clicked = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var new_font_size = size.y * 0.6
	add_theme_font_size_override("font_size", int(new_font_size))
	pass

func show_value() -> void:
	if value > 0:
		text = str(value)

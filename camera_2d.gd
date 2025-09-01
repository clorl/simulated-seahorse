extends Camera2D

var is_dragging = false
var drag_position = Vector2.ZERO
var old_position = Vector2.ZERO

func _process(delta: float) -> void:
	pass

func _input(e):
	if e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT:
		if e.pressed:
			drag_position = get_viewport().get_mouse_position()
			old_position = position
			is_dragging = true
		else:
			is_dragging = false
	if e is InputEventMouseMotion and is_dragging:
		var new_pos = get_viewport().get_mouse_position()
		var delta_pos = new_pos - drag_position  
		position = old_position - delta_pos
	if e is InputEventKey:
		match e.keycode:
			KEY_Z:
				zoom *= 1.1
			KEY_S:
				zoom *= 0.9

extends Area3D

func _input_event(camera, event, event_position, normal, shapeidx):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == "MOUSE_BUTTON_LEFT":
			rotation_degrees.y += 90
			

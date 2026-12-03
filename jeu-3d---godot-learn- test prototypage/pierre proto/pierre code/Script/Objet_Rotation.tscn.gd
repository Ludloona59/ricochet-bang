extends Area3D

var en_rotation = false
var rotation_cible = 0.0
var vitesse_rotation = 10*.0

func _ready() -> void:
	rotation_cible = $"..".rotation.y

func _process(delta: float) -> void:
	if en_rotation:
		$"..".rotation.y = lerp_angle(
			$"..".rotation.y,
			rotation_cible,
			min(vitesse_rotation * delta, 1.0)
		)

		if abs(angle_difference($"..".rotation.y, rotation_cible)) < 0.001:
			$"..".rotation.y = rotation_cible
			en_rotation = false

func _input_event(camera, event, position, normal, shape_idx):
	if event is InputEventMouseButton:
		if event.pressed and not en_rotation:

			if event.button_index == MOUSE_BUTTON_LEFT:
				rotation_cible = $"..".rotation.y + deg_to_rad(90)
				en_rotation = true

			elif event.button_index == MOUSE_BUTTON_RIGHT:
				rotation_cible = $"..".rotation.y - deg_to_rad(90)
				en_rotation = true

extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_texture_button_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/level_1_valid.tscn")	

func _on_level_2_select_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/level_2_valid.tscn")

func _on_retour_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/main_menu.tscn")

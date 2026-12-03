extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_start_lvl_button_pressed() -> void:
	get_tree().change_scene_to_file("res://folder_scène/fonctionne/base prototypage.tscn")


func _on_backto_select_button_pressed() -> void:
	get_tree().change_scene_to_file("res://menu/LevelSelect.tscn")

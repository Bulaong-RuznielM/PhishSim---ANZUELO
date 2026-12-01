extends Node2D


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tutorial/tutorial_02_upgrades.tscn")


func _on_skip_button_pressed() -> void:
	get_tree().change_scene_to_file("res://game/hub/hub.tscn")

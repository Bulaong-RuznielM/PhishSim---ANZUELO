extends Control

func _ready() -> void:
	GameState.reset_var()

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://game/hub/hub.tscn")

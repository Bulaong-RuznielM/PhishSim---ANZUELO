extends Control

func _on_tasks_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_screen.tscn")


func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://game/settings/settings.tscn")


func _on_upgrades_pressed() -> void:
	get_tree().change_scene_to_file("res://game/upgrades/upgrades.tscn")


func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://game/menu/menu.tscn")

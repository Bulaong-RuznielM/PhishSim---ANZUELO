extends Node2D




func _on_exit_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_04_url/challenge.tscn")

# true
func _on_legit_pressed() -> void:
	GameState.task_4_interact[GameState.task_4_interact_email_button] = true
	get_tree().change_scene_to_file("res://game/tasks/task_04_url/result.tscn")

func _on_phishing_pressed() -> void:
	GameState.task_4_interact[GameState.task_4_interact_email_button] = true
	get_tree().change_scene_to_file("res://game/tasks/task_04_url/result.tscn")

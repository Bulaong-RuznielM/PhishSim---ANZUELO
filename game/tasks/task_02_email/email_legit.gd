extends Node2D

func _on_exit_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_02_email/inbox.tscn")

func _on_legit_email_agree_pressed() -> void:
	GameState.task_2_interact[GameState.task_2_interact_email_button] = true
	get_tree().change_scene_to_file("res://game/tasks/task_02_email/result_report.tscn")

func _on_legit_email_report_pressed() -> void:
	GameState.task_2_interact[GameState.task_2_interact_email_button] = true
	get_tree().change_scene_to_file("res://game/tasks/task_02_email/result_agree.tscn")

extends Control


func _on_email_task_exit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_02_email/inbox.tscn")


func _on_scam_agree_button_pressed() -> void:
	GameState.task_2_interact[GameState.task_2_interact_email_button] = true
	get_tree().change_scene_to_file("res://game/tasks/task_02_email/result_agree.tscn")


func _on_scam_report_button_pressed() -> void:
	GameState.task_2_interact[GameState.task_2_interact_email_button] = true
	get_tree().change_scene_to_file("res://game/tasks/task_02_email/result_report.tscn")

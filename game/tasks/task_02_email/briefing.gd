extends Control


func _on_exit_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_screen.tscn")


func _on_understand_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_02_email/inbox.tscn")


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_02_email/inbox.tscn")

extends Control

func _on_email_exit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_02_email/debrief.tscn")

extends Node2D


func _on_task_2_report_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_02_email/inbox.tscn")

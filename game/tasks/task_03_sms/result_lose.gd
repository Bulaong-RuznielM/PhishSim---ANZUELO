extends Node2D


func _on_task_3_lose_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_03_sms/debrief.tscn")

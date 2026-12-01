extends Node2D

func _ready():
	if not (GameState.task_4_remove_task is Dictionary):
		GameState.task_4_remove_task = {}
	if not (GameState.task_4_interact is Dictionary):
		GameState.task_4_interact = {}

	var vbox_container = $MAIN/Control/TextureRect/TextureRect/Banner/ScrollContainer/VBoxContainer
	for child in vbox_container.get_children():
		var node_name = child.name
		GameState.task_4_remove_task[node_name] = false

func _process(_delta: float) -> void:
	var vbox_container = $MAIN/Control/TextureRect/TextureRect/Banner/ScrollContainer/VBoxContainer
	for node_name in GameState.task_4_remove_task.keys():
		if GameState.task_4_remove_task[node_name]:
			continue
		if GameState.task_4_interact.get(node_name, false):
			var node = vbox_container.get_node(node_name)
			if node:
				node.queue_free()
				GameState.task_4_remove_task[node_name] = true


func _on_exit_button_pressed() -> void:
	GameState.task_4_remove_task.clear()
	get_tree().change_scene_to_file("res://game/tasks/task_04_url/debrief.tscn")


func _on_st_url_pressed() -> void:
	GameState.task_4_interact_email_button = "1st URL"
	get_tree().change_scene_to_file("res://game/tasks/task_04_url/url_01.tscn")

func _on_nd_url_pressed() -> void:
	GameState.task_4_interact_email_button = "2nd URL"
	get_tree().change_scene_to_file("res://game/tasks/task_04_url/url_02.tscn")

func _on_rd_url_pressed() -> void:
	GameState.task_4_interact_email_button = "3rd URL"
	get_tree().change_scene_to_file("res://game/tasks/task_04_url/url_03.tscn")

func _on_th_url_pressed() -> void:
	GameState.task_4_interact_email_button = "4th URL"
	get_tree().change_scene_to_file("res://game/tasks/task_04_url/url_04.tscn")

func _on_five_url_pressed() -> void:
	GameState.task_4_interact_email_button = "5th URL"
	get_tree().change_scene_to_file("res://game/tasks/task_04_url/url_05.tscn")

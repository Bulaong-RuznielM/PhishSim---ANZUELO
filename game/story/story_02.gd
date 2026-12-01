extends Node2D




func _on_skip_2_pressed() -> void:
	get_tree().change_scene_to_file("res://game/story/story_03.tscn")


func _on_skip_story_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tutorial/tutorial_01_intro.tscn")

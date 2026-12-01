extends Node2D




func _on_skip_3_pressed() -> void:
	get_tree().change_scene_to_file("res://game/story/story_04.tscn")


func _on_skip_story_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tutorial/tutorial_01_intro.tscn")

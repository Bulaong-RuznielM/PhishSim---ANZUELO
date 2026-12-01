extends Control

func _ready() -> void:
	AudioPlayer.play_music_gamee()

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://game/story/story_01.tscn")

func _on_exit_pressed() -> void:
	get_tree().quit()

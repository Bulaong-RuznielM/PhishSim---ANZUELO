extends Control

const STORY_SCENE := "res://game/story/story_01.tscn"
const SETTINGS_SCENE := "res://game/settings/settings.tscn"

func _ready() -> void:
	AudioPlayer.play_music_gamee()
	GameState.settings_return_scene = "res://game/menu/menu.tscn"

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file(STORY_SCENE)

func _on_settings_pressed() -> void:
	GameState.settings_return_scene = "res://game/menu/menu.tscn"
	get_tree().change_scene_to_file(SETTINGS_SCENE)

func _on_quit_pressed() -> void:
	get_tree().quit()

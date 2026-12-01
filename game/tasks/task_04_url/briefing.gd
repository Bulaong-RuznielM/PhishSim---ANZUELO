extends Control

const PLAY_SCENE := "res://game/tasks/task_04_url/play.tscn"
const TASK_SCENE := "res://game/tasks/task_screen.tscn"

@onready var credits_label: Label = %CreditsLabel

func _ready() -> void:
	credits_label.text = "Credits %d" % GameState.coins

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file(PLAY_SCENE)

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(TASK_SCENE)

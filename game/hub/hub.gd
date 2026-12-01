extends Control

const TASKS_SCENE := "res://game/tasks/task_screen.tscn"
const SETTINGS_SCENE := "res://game/settings/settings.tscn"
const UPGRADES_SCENE := "res://game/upgrades/upgrades.tscn"

@onready var taskbar: PanelContainer = %Taskbar
@onready var hint_label: Label = %HintLabel

func _ready() -> void:
	AudioPlayer.play_music_gamee()
	taskbar.desktop_pressed.connect(_on_desktop_pressed)
	taskbar.tasks_pressed.connect(_on_tasks_pressed)
	taskbar.upgrades_pressed.connect(_on_upgrades_pressed)
	taskbar.settings_pressed.connect(_on_settings_pressed)
	taskbar.set_active_app("")
	hint_label.visible = GameState.completed_tasks.is_empty()

func _on_tasks_pressed() -> void:
	get_tree().change_scene_to_file(TASKS_SCENE)

func _on_upgrades_pressed() -> void:
	get_tree().change_scene_to_file(UPGRADES_SCENE)

func _on_settings_pressed() -> void:
	GameState.settings_return_scene = "res://game/hub/hub.tscn"
	get_tree().change_scene_to_file(SETTINGS_SCENE)

func _on_desktop_pressed() -> void:
	pass

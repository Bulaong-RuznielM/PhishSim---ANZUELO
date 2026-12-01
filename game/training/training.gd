extends Control

const HUB_SCENE := "res://game/hub/hub.tscn"
const STORY_SCENE := "res://game/story/story_01.tscn"
const TUTORIAL_SCENE := "res://game/tutorial/tutorial_01_intro.tscn"

@onready var taskbar: PanelContainer = %Taskbar

func _ready() -> void:
	taskbar.desktop_pressed.connect(_on_desktop_pressed)
	taskbar.tasks_pressed.connect(func() -> void: get_tree().change_scene_to_file("res://game/tasks/task_screen.tscn"))
	taskbar.upgrades_pressed.connect(func() -> void: get_tree().change_scene_to_file("res://game/upgrades/upgrades.tscn"))
	taskbar.settings_pressed.connect(_on_settings_pressed)
	taskbar.set_active_app("")

func _on_story_pressed() -> void:
	get_tree().change_scene_to_file(STORY_SCENE)

func _on_tutorial_pressed() -> void:
	get_tree().change_scene_to_file(TUTORIAL_SCENE)

func _on_desktop_pressed() -> void:
	get_tree().change_scene_to_file(HUB_SCENE)

func _on_settings_pressed() -> void:
	GameState.settings_return_scene = "res://game/training/training.tscn"
	get_tree().change_scene_to_file("res://game/settings/settings.tscn")

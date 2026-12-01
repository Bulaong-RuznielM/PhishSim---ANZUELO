extends Control

const TASKS_SCENE := "res://game/tasks/task_screen.tscn"
const SETTINGS_SCENE := "res://game/settings/settings.tscn"
const UPGRADES_SCENE := "res://game/upgrades/upgrades.tscn"
const TRAINING_SCENE := "res://game/training/training.tscn"

@onready var taskbar: PanelContainer = %Taskbar
@onready var progress_title: Label = %ProgressTitle
@onready var task_progress: ProgressBar = %TaskProgress
@onready var body_label: Label = %BodyLabel

func _ready() -> void:
	AudioPlayer.play_music_gamee()
	taskbar.desktop_pressed.connect(_on_desktop_pressed)
	taskbar.tasks_pressed.connect(_on_tasks_pressed)
	taskbar.upgrades_pressed.connect(_on_upgrades_pressed)
	taskbar.settings_pressed.connect(_on_settings_pressed)
	taskbar.set_active_app("desktop")
	_update_progress()

func _update_progress() -> void:
	var total := TaskCatalog.TASKS.size()
	var completed := 0
	for task: Dictionary in TaskCatalog.TASKS:
		if GameState.completed_tasks.has(String(task.get("id", ""))):
			completed += 1

	progress_title.text = "%d of %d tasks complete" % [completed, total]
	task_progress.max_value = maxf(float(total), 1.0)
	task_progress.value = float(completed)

	if completed <= 0:
		body_label.text = "Start with the first task, or revisit the training if you want a refresher."
	elif completed >= total:
		body_label.text = "All assigned tasks are complete. Replay any task to improve your best score."
	else:
		body_label.text = "Pick up where you left off, or revisit the training for a refresher."

func _on_tasks_pressed() -> void:
	get_tree().change_scene_to_file(TASKS_SCENE)

func _on_upgrades_pressed() -> void:
	get_tree().change_scene_to_file(UPGRADES_SCENE)

func _on_settings_pressed() -> void:
	GameState.settings_return_scene = "res://game/hub/hub.tscn"
	get_tree().change_scene_to_file(SETTINGS_SCENE)

func _on_training_pressed() -> void:
	get_tree().change_scene_to_file(TRAINING_SCENE)

func _on_desktop_pressed() -> void:
	pass

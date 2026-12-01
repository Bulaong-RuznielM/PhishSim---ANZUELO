extends Control

const HUB_SCENE := "res://game/hub/hub.tscn"
const UPGRADES_SCENE := "res://game/upgrades/upgrades.tscn"
const SETTINGS_SCENE := "res://game/settings/settings.tscn"
const TASK_ROW_SCENE := preload("res://game/ui/components/task_row.tscn")

@onready var taskbar: PanelContainer = %Taskbar
@onready var rows: VBoxContainer = %Rows
@onready var summary_label: Label = %SummaryLabel

func _ready() -> void:
	GameState.reset_var()
	taskbar.desktop_pressed.connect(_on_desktop_pressed)
	taskbar.tasks_pressed.connect(func() -> void: pass)
	taskbar.upgrades_pressed.connect(_on_upgrades_pressed)
	taskbar.settings_pressed.connect(_on_settings_pressed)
	taskbar.set_active_app("tasks")
	_build_rows()

func _build_rows() -> void:
	for child in rows.get_children():
		child.queue_free()

	var completed_count := 0
	for task: Dictionary in TaskCatalog.TASKS:
		var task_id := String(task.get("id", ""))
		var completed := GameState.completed_tasks.has(task_id)
		if completed:
			completed_count += 1
		var best_score := int(GameState.best_scores.get(task_id, 0))
		var row := TASK_ROW_SCENE.instantiate()
		rows.add_child(row)
		row.setup(task, completed, best_score)
		row.open_requested.connect(_on_task_requested)
		rows.add_child(HSeparator.new())

	summary_label.text = "%d of %d complete" % [completed_count, TaskCatalog.TASKS.size()]

func _on_task_requested(task_id: String) -> void:
	for task: Dictionary in TaskCatalog.TASKS:
		if String(task.get("id", "")) == task_id:
			get_tree().change_scene_to_file(String(task.get("scene", HUB_SCENE)))
			return

func _on_desktop_pressed() -> void:
	get_tree().change_scene_to_file(HUB_SCENE)

func _on_upgrades_pressed() -> void:
	get_tree().change_scene_to_file(UPGRADES_SCENE)

func _on_settings_pressed() -> void:
	GameState.settings_return_scene = "res://game/tasks/task_screen.tscn"
	get_tree().change_scene_to_file(SETTINGS_SCENE)

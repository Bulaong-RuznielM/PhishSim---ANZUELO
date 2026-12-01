extends Control

const HUB_SCENE := "res://game/hub/hub.tscn"
const TASKS_SCENE := "res://game/tasks/task_screen.tscn"
const SETTINGS_SCENE := "res://game/settings/settings.tscn"

@onready var taskbar: PanelContainer = %Taskbar
@onready var rows: VBoxContainer = %Rows

func _ready() -> void:
	taskbar.desktop_pressed.connect(_on_desktop_pressed)
	taskbar.tasks_pressed.connect(_on_tasks_pressed)
	taskbar.upgrades_pressed.connect(func() -> void: pass)
	taskbar.settings_pressed.connect(_on_settings_pressed)
	taskbar.set_active_app("upgrades")
	_build_rows()

func _build_rows() -> void:
	for index in GameState.power_ups.keys():
		var data: Dictionary = GameState.power_ups[index]
		var row := HBoxContainer.new()
		row.custom_minimum_size = Vector2(0, 88)
		row.add_theme_constant_override("separation", 20)
		rows.add_child(row)

		var details := VBoxContainer.new()
		details.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		details.add_theme_constant_override("separation", 4)
		row.add_child(details)

		var title := Label.new()
		title.text = String(data.get("Name", "Upgrade"))
		title.theme_type_variation = &"HeadingLabel"
		title.add_theme_font_size_override("font_size", 30)
		details.add_child(title)

		var description := Label.new()
		description.text = String(data.get("Description", ""))
		description.theme_type_variation = &"SecondaryLabel"
		description.add_theme_font_size_override("font_size", 26)
		description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		details.add_child(description)

		var status := Label.new()
		status.text = "Locked"
		status.custom_minimum_size = Vector2(120, 0)
		status.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		status.theme_type_variation = &"SecondaryLabel"
		status.add_theme_font_size_override("font_size", 24)
		status.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		row.add_child(status)

		var right_padding := Control.new()
		right_padding.custom_minimum_size = Vector2(20, 0)
		right_padding.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(right_padding)

		rows.add_child(HSeparator.new())

func _on_desktop_pressed() -> void:
	get_tree().change_scene_to_file(HUB_SCENE)

func _on_tasks_pressed() -> void:
	get_tree().change_scene_to_file(TASKS_SCENE)

func _on_settings_pressed() -> void:
	GameState.settings_return_scene = "res://game/upgrades/upgrades.tscn"
	get_tree().change_scene_to_file(SETTINGS_SCENE)

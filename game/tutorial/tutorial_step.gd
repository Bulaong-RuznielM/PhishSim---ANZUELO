extends Control

const HUB_SCENE := "res://game/hub/hub.tscn"

@export var step_index := 1
@export var step_count := 5
@export var focus_app := "tasks"
@export var step_title := ""
@export_multiline var step_body := ""
@export var next_scene := ""
@export var is_final := false

@onready var taskbar: PanelContainer = %Taskbar
@onready var step_counter: Label = %StepCounter
@onready var title_label: Label = %StepTitle
@onready var body_label: Label = %StepBody
@onready var next_button: Button = %NextButton
@onready var skip_button: Button = %SkipButton
@onready var highlight: Panel = %Highlight
@onready var tasks_slot: Control = %TasksSlot
@onready var upgrades_slot: Control = %UpgradesSlot
@onready var settings_slot: Control = %SettingsSlot

func _ready() -> void:
	taskbar.show_navigation = false
	step_counter.text = "Training %d of %d" % [step_index, step_count]
	title_label.text = step_title
	body_label.text = step_body
	next_button.text = "Open Tasks" if is_final else "Next"
	next_button.pressed.connect(_on_next_pressed)
	skip_button.pressed.connect(_on_skip_pressed)
	ThemeManager.mode_changed.connect(_on_theme_changed)
	get_viewport().size_changed.connect(_position_highlight)
	_style_highlight()
	await get_tree().process_frame
	_position_highlight()

func _style_highlight() -> void:
	var accent := ThemeManager.accent_color()
	var style := StyleBoxFlat.new()
	style.bg_color = Color(accent.r, accent.g, accent.b, 0.12)
	style.border_width_left = 3
	style.border_width_top = 3
	style.border_width_right = 3
	style.border_width_bottom = 3
	style.border_color = accent
	style.corner_radius_top_left = 10
	style.corner_radius_top_right = 10
	style.corner_radius_bottom_right = 10
	style.corner_radius_bottom_left = 10
	highlight.add_theme_stylebox_override("panel", style)

func _on_theme_changed(_mode: String) -> void:
	_style_highlight()
	_position_highlight()

func _position_highlight() -> void:
	var slot: Control = null
	match focus_app:
		"tasks": slot = tasks_slot
		"upgrades": slot = upgrades_slot
		"settings": slot = settings_slot
	if slot == null:
		highlight.visible = false
		return
	highlight.visible = true
	highlight.global_position = slot.global_position - Vector2(10, 10)
	highlight.size = slot.size + Vector2(20, 20)

func _on_next_pressed() -> void:
	if is_final:
		get_tree().change_scene_to_file(HUB_SCENE)
	elif not next_scene.is_empty():
		get_tree().change_scene_to_file(next_scene)
	else:
		get_tree().change_scene_to_file(HUB_SCENE)

func _on_skip_pressed() -> void:
	get_tree().change_scene_to_file(HUB_SCENE)

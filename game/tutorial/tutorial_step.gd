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
	await get_tree().process_frame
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

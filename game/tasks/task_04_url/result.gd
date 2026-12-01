extends Control

const HUB_SCENE := "res://game/hub/hub.tscn"
const PLAY_SCENE := "res://game/tasks/task_04_url/play.tscn"
const ROW_SCENE := preload("res://game/tasks/task_04_url/result_row.tscn")

@onready var summary_label: Label = %SummaryLabel
@onready var message_label: Label = %MessageLabel
@onready var reward_label: Label = %RewardLabel
@onready var rows: VBoxContainer = %Rows
@onready var total_credits_label: Label = %TotalCreditsLabel

func _ready() -> void:
	reward_label.add_theme_color_override("font_color", ThemeManager.success_color())
	ThemeManager.mode_changed.connect(_on_theme_changed)
	var result := GameState.last_result
	if result.is_empty():
		summary_label.text = "No report available"
		message_label.text = "Start the URL challenge from the task screen."
		reward_label.text = ""
		total_credits_label.text = "Credits %d" % GameState.coins
		return

	var correct := int(result.get("correct", 0))
	var total := int(result.get("total", 0))
	var reward := int(result.get("reward", 0))
	var first_clear := bool(result.get("first_clear", false))
	var answers: Array = result.get("answers", [])

	summary_label.text = "%d of %d correct" % [correct, total]
	reward_label.text = "+%d credits" % reward
	total_credits_label.text = "Credits %d" % GameState.coins

	if correct == total:
		message_label.text = "Perfect run. You spotted every fake URL."
	elif correct >= total - 1:
		message_label.text = "Strong work. One more careful check would make this perfect."
	else:
		message_label.text = "Keep practising. The registered domain is the part that matters most."

	if not first_clear:
		summary_label.text += "  ·  replay"

	for answer: Dictionary in answers:
		var row := ROW_SCENE.instantiate()
		rows.add_child(row)
		row.setup(answer)
		rows.add_child(HSeparator.new())

func _on_theme_changed(_mode: String) -> void:
	reward_label.add_theme_color_override("font_color", ThemeManager.success_color())

func _on_retry_pressed() -> void:
	get_tree().change_scene_to_file(PLAY_SCENE)

func _on_desktop_pressed() -> void:
	get_tree().change_scene_to_file(HUB_SCENE)

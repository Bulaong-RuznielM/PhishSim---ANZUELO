extends Control

const TASK_ID := "task_04_url"
const RESULT_SCENE := "res://game/tasks/task_04_url/result.tscn"
const TASK_SCENE := "res://game/tasks/task_screen.tscn"
const HUB_SCENE := "res://game/hub/hub.tscn"
const CASE_PATHS := [
	"res://game/tasks/task_04_url/cases/url_01.tres",
	"res://game/tasks/task_04_url/cases/url_02.tres",
	"res://game/tasks/task_04_url/cases/url_03.tres",
	"res://game/tasks/task_04_url/cases/url_04.tres",
	"res://game/tasks/task_04_url/cases/url_05.tres",
	"res://game/tasks/task_04_url/cases/url_06.tres",
	"res://game/tasks/task_04_url/cases/url_07.tres",
	"res://game/tasks/task_04_url/cases/url_08.tres",
	"res://game/tasks/task_04_url/cases/url_09.tres",
	"res://game/tasks/task_04_url/cases/url_10.tres",
]

@onready var browser_title: Label = %BrowserTitle
@onready var url_label: Label = %UrlLabel
@onready var case_label: Label = %CaseLabel
@onready var credits_label: Label = %CreditsLabel
@onready var legit_button: Button = %LegitButton
@onready var phishing_button: Button = %PhishingButton
@onready var feedback_overlay: Control = %FeedbackOverlay
@onready var feedback_dialog: PanelContainer = %Dialog
@onready var dialog_title: Label = %DialogTitle
@onready var verdict_label: Label = %VerdictLabel
@onready var reason_label: Label = %ReasonLabel
@onready var clue_label: Label = %ClueLabel
@onready var next_button: Button = %NextButton

var _cases: Array[UrlCase] = []
var _answers: Array[Dictionary] = []
var _index := 0
var _correct := 0
var _answered := false
var _last_correct := false

func _ready() -> void:
	_load_cases()
	if _cases.is_empty():
		push_error("Task 04 has no URL cases. Returning to the task screen.")
		get_tree().change_scene_to_file(TASK_SCENE)
		return

	GameState.coins_changed.connect(_on_coins_changed)
	ThemeManager.mode_changed.connect(_on_theme_changed)
	_update_credits()
	_show_case()

func _load_cases() -> void:
	for path: String in CASE_PATHS:
		var url_case := load(path) as UrlCase
		if url_case == null:
			push_warning("Could not load URL case: %s" % path)
			continue
		_cases.append(url_case)

func _show_case() -> void:
	_answered = false
	feedback_overlay.visible = false
	legit_button.disabled = false
	phishing_button.disabled = false

	var url_case := _cases[_index]
	browser_title.text = url_case.page_title
	url_label.text = url_case.url
	case_label.text = "Case %d of %d" % [_index + 1, _cases.size()]

func _answer(is_phishing_choice: bool) -> void:
	if _answered:
		return
	_answered = true

	var url_case := _cases[_index]
	var is_correct := is_phishing_choice == url_case.is_phishing
	_last_correct = is_correct
	if is_correct:
		_correct += 1

	_answers.append({
		"url": url_case.url,
		"registered_domain": url_case.registered_domain,
		"is_phishing": url_case.is_phishing,
		"chosen_phishing": is_phishing_choice,
		"correct": is_correct,
		"clue": url_case.clue,
	})

	var verdict := "Phishing" if url_case.is_phishing else "Legitimate"
	verdict_label.text = ("Correct: " if is_correct else "Incorrect: ") + verdict
	verdict_label.add_theme_color_override("font_color", ThemeManager.success_color() if is_correct else ThemeManager.danger_color())
	reason_label.text = url_case.explanation
	clue_label.text = url_case.clue
	next_button.text = "See report" if _index == _cases.size() - 1 else "Next case"
	feedback_overlay.visible = true

	legit_button.disabled = true
	phishing_button.disabled = true
	_style_feedback(is_correct)

func _style_feedback(is_correct: bool) -> void:
	var accent := ThemeManager.success_color() if is_correct else ThemeManager.danger_color()
	var dark := ThemeManager.is_dark()
	var background: Color
	if dark:
		background = Color(0.07, 0.19, 0.14, 1) if is_correct else Color(0.23, 0.09, 0.11, 1)
	else:
		background = Color(0.875, 0.965, 0.867, 1) if is_correct else Color(0.992, 0.906, 0.914, 1)

	var style := StyleBoxFlat.new()
	style.bg_color = background
	style.border_width_left = 2
	style.border_width_top = 2
	style.border_width_right = 2
	style.border_width_bottom = 2
	style.border_color = accent
	style.corner_radius_top_left = 14
	style.corner_radius_top_right = 14
	style.corner_radius_bottom_right = 14
	style.corner_radius_bottom_left = 14
	style.content_margin_left = 24
	style.content_margin_top = 18
	style.content_margin_right = 24
	style.content_margin_bottom = 18
	feedback_dialog.add_theme_stylebox_override("panel", style)
	verdict_label.add_theme_color_override("font_color", accent)
	dialog_title.add_theme_color_override("font_color", Color(0.949, 0.961, 0.973, 1) if dark else Color(0.106, 0.106, 0.106, 1))
	reason_label.add_theme_color_override("font_color", Color(0.949, 0.961, 0.973, 1) if dark else Color(0.106, 0.106, 0.106, 1))
	clue_label.add_theme_color_override("font_color", Color(0.667, 0.714, 0.769, 1) if dark else Color(0.361, 0.361, 0.361, 1))

func _on_legit_pressed() -> void:
	_answer(false)

func _on_phishing_pressed() -> void:
	_answer(true)

func _on_next_pressed() -> void:
	if not _answered:
		return
	_index += 1
	if _index >= _cases.size():
		_finish()
	else:
		_show_case()

func _finish() -> void:
	GameState.complete_task(TASK_ID, _correct, _cases.size(), _answers)
	get_tree().change_scene_to_file(RESULT_SCENE)

func _on_desktop_pressed() -> void:
	get_tree().change_scene_to_file(HUB_SCENE)

func _update_credits() -> void:
	credits_label.text = "Credits %d" % GameState.coins

func _on_coins_changed(total: int) -> void:
	credits_label.text = "Credits %d" % total

func _on_theme_changed(_mode: String) -> void:
	if _answered:
		_style_feedback(_last_correct)

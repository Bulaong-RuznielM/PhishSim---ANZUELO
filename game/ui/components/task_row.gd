extends HBoxContainer

signal open_requested(task_id: String)

@onready var number_label: Label = %NumberLabel
@onready var title_label: Label = %TitleLabel
@onready var description_label: Label = %DescriptionLabel
@onready var status_label: Label = %StatusLabel
@onready var best_label: Label = %BestLabel
@onready var open_button: Button = %OpenButton

var _task_id := ""
var _completed := false
var _best_score := 0

func _ready() -> void:
	open_button.pressed.connect(func() -> void: open_requested.emit(_task_id))
	ThemeManager.mode_changed.connect(_on_theme_changed)

func setup(task: Dictionary, completed: bool, best_score: int) -> void:
	_task_id = String(task.get("id", ""))
	_completed = completed
	_best_score = best_score
	number_label.text = String(task.get("number", ""))
	title_label.text = String(task.get("title", ""))
	description_label.text = String(task.get("description", ""))

	if completed:
		status_label.text = "Complete"
		best_label.text = "Best %d" % best_score
	else:
		status_label.text = "Not started"
		best_label.text = ""

	open_button.text = "Review" if completed else "Open"
	_update_colors()

func _update_colors() -> void:
	number_label.add_theme_color_override("font_color", ThemeManager.accent_color())
	status_label.add_theme_color_override(
		"font_color",
		ThemeManager.success_color() if _completed else ThemeManager.secondary_color()
	)

func _on_theme_changed(_mode: String) -> void:
	_update_colors()

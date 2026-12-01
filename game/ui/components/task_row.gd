extends HBoxContainer

signal open_requested(task_id: String)

const SUCCESS_COLOR := Color(0.054902, 0.439216, 0.054902, 1)

@onready var number_label: Label = %NumberLabel
@onready var title_label: Label = %TitleLabel
@onready var description_label: Label = %DescriptionLabel
@onready var status_label: Label = %StatusLabel
@onready var best_label: Label = %BestLabel
@onready var open_button: Button = %OpenButton

var _task_id := ""

func _ready() -> void:
	open_button.pressed.connect(func() -> void: open_requested.emit(_task_id))

func setup(task: Dictionary, completed: bool, best_score: int) -> void:
	_task_id = String(task.get("id", ""))
	number_label.text = String(task.get("number", ""))
	title_label.text = String(task.get("title", ""))
	description_label.text = String(task.get("description", ""))

	if completed:
		status_label.text = "Complete"
		status_label.add_theme_color_override("font_color", SUCCESS_COLOR)
		best_label.text = "Best %d" % best_score
	else:
		status_label.text = "Not started"
		status_label.add_theme_color_override("font_color", Color(0.360784, 0.360784, 0.360784, 1))
		best_label.text = ""

	open_button.text = "Review" if completed else "Open"

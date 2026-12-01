extends HBoxContainer

const SUCCESS_COLOR := Color(0.054902, 0.439216, 0.054902, 1)
const DANGER_COLOR := Color(0.694118, 0.054902, 0.109804, 1)

@onready var url_label: Label = %ResultUrl
@onready var clue_label: Label = %ResultClue
@onready var verdict_label: Label = %ResultVerdict
@onready var status_label: Label = %ResultStatus

func setup(answer: Dictionary) -> void:
	url_label.text = String(answer.get("url", ""))
	clue_label.text = String(answer.get("clue", ""))

	var is_phishing := bool(answer.get("is_phishing", false))
	verdict_label.text = "Phishing" if is_phishing else "Legitimate"
	verdict_label.add_theme_color_override("font_color", DANGER_COLOR if is_phishing else SUCCESS_COLOR)

	var correct := bool(answer.get("correct", false))
	status_label.text = "OK" if correct else "MISS"
	status_label.add_theme_color_override("font_color", SUCCESS_COLOR if correct else DANGER_COLOR)

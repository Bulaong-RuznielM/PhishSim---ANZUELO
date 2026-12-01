extends HBoxContainer

@onready var url_label: Label = %ResultUrl
@onready var clue_label: Label = %ResultClue
@onready var verdict_label: Label = %ResultVerdict
@onready var status_label: Label = %ResultStatus

func setup(answer: Dictionary) -> void:
	url_label.text = String(answer.get("url", ""))
	clue_label.text = String(answer.get("clue", ""))

	var is_phishing := bool(answer.get("is_phishing", false))
	verdict_label.text = "Phishing" if is_phishing else "Legitimate"
	verdict_label.add_theme_color_override("font_color", ThemeManager.danger_color() if is_phishing else ThemeManager.success_color())

	var correct := bool(answer.get("correct", false))
	status_label.text = "OK" if correct else "MISS"
	status_label.add_theme_color_override("font_color", ThemeManager.success_color() if correct else ThemeManager.danger_color())

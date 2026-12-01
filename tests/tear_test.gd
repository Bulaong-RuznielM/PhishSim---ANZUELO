extends Control

@onready var bar: ColorRect = $Bar
@onready var label: Label = $Label

var _direction := 1.0
var _speed := 12.0

func _process(delta: float) -> void:
	bar.position.x += _speed * _direction * delta * 60.0
	if bar.position.x > 1840.0:
		bar.position.x = 1840.0
		_direction = -1.0
	elif bar.position.x < 0.0:
		bar.position.x = 0.0
		_direction = 1.0
	label.text = "VSync tear test — Esc to quit — x %.0f" % bar.position.x

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().quit()

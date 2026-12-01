extends ScrollContainer


@export var card_scale = 1 # (float, 0.5, 1, 0.1)
@export var card_current_scale = 1.3 # (float, 1, 1.5, 0.1)
@export var scroll_duration = 1.3 # (float, 0.1, 1, 0.1)

var card_current_index: int = 0
var card_x_positions: Array = []

var scroll_tween: Tween
@onready var margin_r: int = $CenterContainer/MarginContainer.get("theme_override_constants/margin_right")
@onready var card_space: int = $CenterContainer/MarginContainer/HBoxContainer.get("theme_override_constants/separation")
@onready var card_nodes: Array = $CenterContainer/MarginContainer/HBoxContainer.get_children()


func _ready() -> void:
	get_h_scroll_bar().modulate.a = 0
	call_deferred("_set_initial_positions")


func _set_initial_positions()->void:
	for _card in card_nodes:
		var _card_pos_x: float = (margin_r + _card.position.x) - ((size.x - _card.size.x) / 2)
		_card.pivot_offset = (_card.size / 2)
		card_x_positions.append(_card_pos_x)
	scroll_horizontal = card_x_positions[card_current_index]
	scroll()

func _process(_delta: float) -> void:
	if card_x_positions.is_empty():
		return
	for _index in range(card_x_positions.size()):
		var _card_pos_x: float = card_x_positions[_index]
		var _swipe_length: float = (card_nodes[_index].size.x / 2) + (card_space / 2)
		var _swipe_current_length: float = abs(_card_pos_x - scroll_horizontal)
		var _card_scale: float = remap(_swipe_current_length, _swipe_length, 0, card_scale, card_current_scale)
		var _card_opacity: float = remap(_swipe_current_length, _swipe_length, 0, 0.3, 1)

		_card_scale = clamp(_card_scale, card_scale, card_current_scale)
		_card_opacity = clamp(_card_opacity, 0.3, 1)

		card_nodes[_index].scale = Vector2(_card_scale, _card_scale)
		card_nodes[_index].modulate.a = _card_opacity

		if _swipe_current_length < _swipe_length:
			card_current_index = _index


func scroll() -> void:
	if card_x_positions.is_empty():
		return
	if scroll_tween != null and scroll_tween.is_valid():
		scroll_tween.kill()
	scroll_tween = create_tween().set_parallel(true)
	scroll_tween.tween_property(
		self,
		"scroll_horizontal",
		card_x_positions[card_current_index],
		scroll_duration).from(scroll_horizontal).set_trans(scroll_tween.TRANS_BACK).set_ease(scroll_tween.EASE_OUT)

	for _index in range(card_nodes.size()):
		var _card_scale: float = card_current_scale if _index == card_current_index else card_scale
		scroll_tween.tween_property(
			card_nodes[_index],
			"scale",
			Vector2(_card_scale,_card_scale),
			scroll_duration,).from(card_nodes[_index].scale).set_trans(scroll_tween.TRANS_QUAD).set_ease(scroll_tween.EASE_OUT)



func _on_ScrollContainer_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			if scroll_tween != null and scroll_tween.is_valid():
				scroll_tween.kill()
		else:
			scroll()

func _on_task_1_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_01_popups/briefing.tscn")

func _on_task_2_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_02_email/briefing.tscn")

func _on_task_3_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_03_sms/briefing.tscn")

func _on_task_4_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_04_url/briefing.tscn")

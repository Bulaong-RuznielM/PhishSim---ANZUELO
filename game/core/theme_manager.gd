extends Node

signal mode_changed(mode: String)

const DARK_THEME := preload("res://game/ui/themes/desktop_theme.tres")
const LIGHT_THEME := preload("res://game/ui/themes/desktop_light.tres")

var mode: String = "dark"

func _ready() -> void:
	_load_mode()
	get_tree().scene_changed.connect(_on_scene_changed)
	call_deferred("_apply_to_current_scene")

func set_mode(value: String, persist: bool = true) -> void:
	var normalized := "light" if value == "light" else "dark"
	if normalized == mode:
		return
	mode = normalized
	if persist:
		_save_mode()
	_apply_to_current_scene()
	mode_changed.emit(mode)

func is_dark() -> bool:
	return mode == "dark"

func current_theme() -> Theme:
	return DARK_THEME if is_dark() else LIGHT_THEME

func accent_color() -> Color:
	return Color("#4F8FD8") if is_dark() else Color("#0F6CBD")

func secondary_color() -> Color:
	return Color("#AAB6C4") if is_dark() else Color("#5C5C5C")

func success_color() -> Color:
	return Color("#4ADE80") if is_dark() else Color("#0E700E")

func danger_color() -> Color:
	return Color("#FF7B72") if is_dark() else Color("#B10E1C")

func _on_scene_changed() -> void:
	call_deferred("_apply_to_current_scene")

func _apply_to_current_scene() -> void:
	var scene := get_tree().current_scene
	if scene is Control:
		scene.theme = current_theme()

func _load_mode() -> void:
	mode = "light" if String(SettingsStore.get_value("appearance", "mode", "dark")) == "light" else "dark"

func _save_mode() -> void:
	SettingsStore.set_value("appearance", "mode", mode)

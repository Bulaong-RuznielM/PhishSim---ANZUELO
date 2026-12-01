extends Node

const DEFAULT_MAX_FPS := 60

var vsync_enabled: bool = true
var max_fps: int = DEFAULT_MAX_FPS

func _ready() -> void:
	_load()
	_apply()

func set_vsync(enabled: bool) -> void:
	vsync_enabled = enabled
	_apply()
	_save()

func set_max_fps(value: int) -> void:
	max_fps = value
	_apply()
	_save()

func _load() -> void:
	vsync_enabled = bool(SettingsStore.get_value("display", "vsync", true))
	max_fps = int(SettingsStore.get_value("display", "max_fps", DEFAULT_MAX_FPS))
	if max_fps <= 0:
		max_fps = int(DisplayServer.screen_get_refresh_rate())
		if max_fps <= 0:
			max_fps = DEFAULT_MAX_FPS

func _apply() -> void:
	if DisplayServer.has_method("window_set_vsync_mode"):
		DisplayServer.call("window_set_vsync_mode", 1 if vsync_enabled else 0)
	Engine.max_fps = max_fps

func _save() -> void:
	SettingsStore.set_values("display", {
		"vsync": vsync_enabled,
		"max_fps": max_fps,
	})

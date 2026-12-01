extends Control

const SETTINGS_PATH := "user://settings.cfg"
const BUSES := {
	"master": "Master",
	"music": "Music",
	"sfx": "sfx",
}
const DEFAULTS := {
	"master": 1.0,
	"music": 0.8,
	"sfx": 1.0,
}

@onready var master_slider: HSlider = %MasterVolumeHSlider
@onready var music_slider: HSlider = %MusicVolumeHSlider
@onready var sfx_slider: HSlider = %SoundEffectsVolumeHSlider

var _values: Dictionary = DEFAULTS.duplicate()

func _ready() -> void:
	_load_settings()
	_apply_settings()
	_sync_sliders()

	master_slider.value_changed.connect(_on_volume_changed.bind("master"))
	music_slider.value_changed.connect(_on_volume_changed.bind("music"))
	sfx_slider.value_changed.connect(_on_volume_changed.bind("sfx"))
	master_slider.drag_ended.connect(_on_drag_ended)
	music_slider.drag_ended.connect(_on_drag_ended)
	sfx_slider.drag_ended.connect(_on_drag_ended)

func _load_settings() -> void:
	var config := ConfigFile.new()
	if config.load(SETTINGS_PATH) != OK:
		return
	for key: String in DEFAULTS:
		_values[key] = clampf(float(config.get_value("audio", key, DEFAULTS[key])), 0.0, 1.0)

func _save_settings() -> void:
	var config := ConfigFile.new()
	for key: String in DEFAULTS:
		config.set_value("audio", key, _values[key])
	config.save(SETTINGS_PATH)

func _apply_settings() -> void:
	for key: String in BUSES:
		var bus_index := AudioServer.get_bus_index(BUSES[key])
		if bus_index < 0:
			continue
		var linear_value: float = clampf(float(_values[key]), 0.0, 1.0)
		AudioServer.set_bus_volume_db(bus_index, linear_to_db(maxf(linear_value, 0.0001)))
		AudioServer.set_bus_mute(bus_index, is_zero_approx(linear_value))

func _sync_sliders() -> void:
	master_slider.set_value_no_signal(_values["master"])
	music_slider.set_value_no_signal(_values["music"])
	sfx_slider.set_value_no_signal(_values["sfx"])

func _on_volume_changed(value: float, key: String) -> void:
	_values[key] = clampf(value, 0.0, 1.0)
	_apply_settings()

func _on_drag_ended(_value_changed: bool) -> void:
	_save_settings()

func _on_exit_setting_pressed() -> void:
	_save_settings()
	get_tree().change_scene_to_file("res://game/hub/hub.tscn")

func _on_master_volume_h_slider_mouse_exited() -> void:
	master_slider.release_focus()

func _on_music_volume_h_slider_mouse_exited() -> void:
	music_slider.release_focus()

func _on_sound_effects_volume_h_slider_mouse_exited() -> void:
	sfx_slider.release_focus()

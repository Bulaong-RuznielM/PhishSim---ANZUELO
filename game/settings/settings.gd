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
const FRAME_RATES := [30, 60, 120]

@onready var master_slider: HSlider = %MasterVolumeHSlider
@onready var music_slider: HSlider = %MusicVolumeHSlider
@onready var sfx_slider: HSlider = %SoundEffectsVolumeHSlider
@onready var master_value: Label = %MasterValue
@onready var music_value: Label = %MusicValue
@onready var sfx_value: Label = %SFXValue
@onready var vsync_check: CheckButton = %VSyncCheck
@onready var frame_rate_option: OptionButton = %FrameRateOption
@onready var taskbar: PanelContainer = %Taskbar

var _values: Dictionary = DEFAULTS.duplicate()

func _ready() -> void:
	_load_audio()
	_apply_audio()
	_sync_audio_controls()
	_setup_display_controls()

	master_slider.value_changed.connect(_on_volume_changed.bind("master"))
	music_slider.value_changed.connect(_on_volume_changed.bind("music"))
	sfx_slider.value_changed.connect(_on_volume_changed.bind("sfx"))
	master_slider.drag_ended.connect(_on_audio_drag_ended)
	music_slider.drag_ended.connect(_on_audio_drag_ended)
	sfx_slider.drag_ended.connect(_on_audio_drag_ended)
	vsync_check.toggled.connect(_on_vsync_toggled)
	frame_rate_option.item_selected.connect(_on_frame_rate_selected)

	taskbar.desktop_pressed.connect(_on_desktop_pressed)
	taskbar.tasks_pressed.connect(_on_tasks_pressed)
	taskbar.upgrades_pressed.connect(_on_upgrades_pressed)
	taskbar.settings_pressed.connect(func() -> void: pass)
	taskbar.set_active_app("settings")

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(GameState.settings_return_scene)

func _on_desktop_pressed() -> void:
	get_tree().change_scene_to_file("res://game/hub/hub.tscn")

func _on_tasks_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_screen.tscn")

func _on_upgrades_pressed() -> void:
	get_tree().change_scene_to_file("res://game/upgrades/upgrades.tscn")

func _load_audio() -> void:
	var config := ConfigFile.new()
	if config.load(SETTINGS_PATH) != OK:
		return
	for key: String in DEFAULTS:
		_values[key] = clampf(float(config.get_value("audio", key, DEFAULTS[key])), 0.0, 1.0)

func _save_audio() -> void:
	var config := ConfigFile.new()
	config.load(SETTINGS_PATH)
	for key: String in DEFAULTS:
		config.set_value("audio", key, _values[key])
	config.save(SETTINGS_PATH)

func _apply_audio() -> void:
	for key: String in BUSES:
		var bus_index := AudioServer.get_bus_index(BUSES[key])
		if bus_index < 0:
			continue
		var linear_value: float = clampf(float(_values[key]), 0.0, 1.0)
		AudioServer.set_bus_volume_db(bus_index, linear_to_db(maxf(linear_value, 0.0001)))
		AudioServer.set_bus_mute(bus_index, is_zero_approx(linear_value))

func _sync_audio_controls() -> void:
	_set_slider(master_slider, master_value, _values["master"])
	_set_slider(music_slider, music_value, _values["music"])
	_set_slider(sfx_slider, sfx_value, _values["sfx"])

func _set_slider(slider: HSlider, value_label: Label, value: float) -> void:
	slider.set_value_no_signal(value)
	value_label.text = "%d%%" % roundi(value * 100.0)

func _on_volume_changed(value: float, key: String) -> void:
	_values[key] = clampf(value, 0.0, 1.0)
	match key:
		"master": master_value.text = "%d%%" % roundi(value * 100.0)
		"music": music_value.text = "%d%%" % roundi(value * 100.0)
		"sfx": sfx_value.text = "%d%%" % roundi(value * 100.0)
	_apply_audio()

func _on_audio_drag_ended(_changed: bool) -> void:
	_save_audio()

func _setup_display_controls() -> void:
	vsync_check.set_pressed_no_signal(DisplayManager.vsync_enabled)
	vsync_check.text = "On" if DisplayManager.vsync_enabled else "Off"
	frame_rate_option.clear()
	for fps: int in FRAME_RATES:
		frame_rate_option.add_item("%d fps" % fps)
	var current_index := FRAME_RATES.find(DisplayManager.max_fps)
	frame_rate_option.select(maxi(current_index, 0))

func _on_vsync_toggled(enabled: bool) -> void:
	vsync_check.text = "On" if enabled else "Off"
	DisplayManager.set_vsync(enabled)

func _on_frame_rate_selected(index: int) -> void:
	if index < 0 or index >= FRAME_RATES.size():
		return
	DisplayManager.set_max_fps(FRAME_RATES[index])

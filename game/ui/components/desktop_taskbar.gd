extends PanelContainer

signal desktop_pressed
signal tasks_pressed
signal upgrades_pressed
signal settings_pressed

@export var show_navigation := true:
	set(value):
		show_navigation = value
		if is_node_ready() and nav_group != null:
			nav_group.visible = value

@onready var nav_group: Control = %NavGroup
@onready var desktop_button: Button = %DesktopButton
@onready var tasks_button: Button = %TasksButton
@onready var upgrades_button: Button = %UpgradesButton
@onready var settings_button: Button = %SettingsButton
@onready var clock_label: Label = %ClockLabel
@onready var credits_label: Label = %CreditsLabel

var _active_app := ""
var _clock_accumulator := 0.0

func _ready() -> void:
	nav_group.visible = show_navigation
	desktop_button.pressed.connect(func() -> void: desktop_pressed.emit())
	tasks_button.pressed.connect(func() -> void: tasks_pressed.emit())
	upgrades_button.pressed.connect(func() -> void: upgrades_pressed.emit())
	settings_button.pressed.connect(func() -> void: settings_pressed.emit())
	GameState.coins_changed.connect(_on_credits_changed)
	_update_credits(GameState.coins)
	_update_clock()

func _process(delta: float) -> void:
	_clock_accumulator += delta
	if _clock_accumulator >= 1.0:
		_clock_accumulator = 0.0
		_update_clock()

func set_active_app(app: String) -> void:
	_active_app = app
	for pair in [
		["desktop", desktop_button],
		["tasks", tasks_button],
		["upgrades", upgrades_button],
		["settings", settings_button],
	]:
		var button: Button = pair[1]
		button.theme_type_variation = &"NavActive" if pair[0] == _active_app else &""

func _on_credits_changed(total: int) -> void:
	_update_credits(total)

func _update_credits(total: int) -> void:
	credits_label.text = "Credits %d" % total

func _update_clock() -> void:
	var time := Time.get_time_dict_from_system()
	clock_label.text = "%02d:%02d" % [int(time.hour), int(time.minute)]

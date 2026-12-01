extends Control

const INTRO_VIDEO_PATH := "res://ASSETS/CutScenes/intro/0406-copy.ogv"
const MENU_SCENE := "res://game/menu/menu.tscn"

@onready var video_player: VideoStreamPlayer = $VideoPlayer

var _leaving := false

func _ready() -> void:
	var video_resource := load(INTRO_VIDEO_PATH) as VideoStream
	if video_resource == null:
		push_warning("Intro video could not be loaded; skipping to the menu.")
		call_deferred("_change_to_menu_scene")
		return

	video_player.stream = video_resource
	await get_tree().create_timer(1.0).timeout
	if not _leaving:
		video_player.play()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_on_skip_pressed()

func _on_intro_video_stream_player_finished() -> void:
	await get_tree().create_timer(1.0).timeout
	_change_to_menu_scene()

func _on_skip_pressed() -> void:
	_change_to_menu_scene()

func _change_to_menu_scene() -> void:
	if _leaving:
		return
	_leaving = true
	video_player.stop()
	get_tree().change_scene_to_file(MENU_SCENE)

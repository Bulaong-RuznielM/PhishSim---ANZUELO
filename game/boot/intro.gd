extends Control

const INTRO_VIDEO_PATH := "res://ASSETS/CutScenes/intro/0406-copy.ogv"
const MENU_SCENE := "res://game/menu/menu.tscn"

@onready var video_player: VideoStreamPlayer = $intro_VideoStreamPlayer

func _ready() -> void:
	var video_resource := load(INTRO_VIDEO_PATH) as VideoStream
	if video_resource == null:
		push_warning("Intro video could not be loaded; skipping to the menu.")
		call_deferred("_change_to_menu_scene")
		return

	video_player.stream = video_resource
	await get_tree().create_timer(1.0).timeout
	video_player.play()

func _on_intro_video_stream_player_finished() -> void:
	await get_tree().create_timer(1.0).timeout
	call_deferred("_change_to_menu_scene")

func _change_to_menu_scene() -> void:
	get_tree().change_scene_to_file(MENU_SCENE)

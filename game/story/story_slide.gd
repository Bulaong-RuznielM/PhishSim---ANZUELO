extends Control

const TUTORIAL_SCENE := "res://game/tutorial/tutorial_01_intro.tscn"

@export var slide_texture: Texture2D
@export var slide_index := 1
@export var slide_count := 7
@export var next_scene := ""

@onready var image: TextureRect = %Image
@onready var case_label: Label = %CaseLabel
@onready var next_button: Button = %NextButton

func _ready() -> void:
	image.texture = slide_texture
	case_label.text = "Case file %d / %d" % [slide_index, slide_count]
	next_button.text = "Continue" if slide_index == slide_count else "Next"

func _on_next_pressed() -> void:
	if next_scene.is_empty():
		get_tree().change_scene_to_file(TUTORIAL_SCENE)
	else:
		get_tree().change_scene_to_file(next_scene)

func _on_skip_pressed() -> void:
	get_tree().change_scene_to_file(TUTORIAL_SCENE)

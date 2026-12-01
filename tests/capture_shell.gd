extends SceneTree

const SCENES := {
	"menu": "res://game/menu/menu.tscn",
	"hub": "res://game/hub/hub.tscn",
	"tasks": "res://game/tasks/task_screen.tscn",
	"settings": "res://game/settings/settings.tscn",
	"upgrades": "res://game/upgrades/upgrades.tscn",
	"story": "res://game/story/story_01.tscn",
	"tutorial": "res://game/tutorial/tutorial_01_intro.tscn",
}

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	await process_frame
	for key: String in SCENES:
		var packed := load(SCENES[key]) as PackedScene
		var screen := packed.instantiate()
		root.add_child(screen)
		await process_frame
		await process_frame
		var image := root.get_texture().get_image()
		image.save_png("user://shell_%s.png" % key)
		print("saved ", key, " ", image.get_size())
		screen.queue_free()
		await process_frame
	quit()

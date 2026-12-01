extends SceneTree

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	await process_frame
	var game_state := root.get_node_or_null("GameState")
	if game_state != null:
		game_state.coins = 40
	var packed := load("res://game/tasks/task_04_url/briefing.tscn") as PackedScene
	var screen := packed.instantiate()
	root.add_child(screen)
	await process_frame
	await process_frame
	var image := root.get_texture().get_image()
	image.save_png("user://task_04_briefing.png")
	print("saved briefing ", image.get_size())
	quit()

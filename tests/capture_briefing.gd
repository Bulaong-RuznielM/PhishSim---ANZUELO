extends SceneTree

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	await process_frame
	var theme_manager := root.get_node("/root/ThemeManager")
	theme_manager.set_mode("dark", false)
	var game_state := root.get_node_or_null("GameState")
	if game_state != null:
		game_state.coins = 40
	var packed := load("res://game/tasks/task_04_url/briefing.tscn") as PackedScene
	var screen := packed.instantiate()
	screen.theme = theme_manager.current_theme()
	root.add_child(screen)
	await process_frame
	await process_frame
	var image := root.get_texture().get_image()
	image.save_png("user://task_04_briefing.png")
	print("saved briefing ", image.get_size())
	quit()

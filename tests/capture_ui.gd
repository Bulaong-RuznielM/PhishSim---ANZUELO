extends SceneTree

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	var theme_manager := root.get_node("/root/ThemeManager")
	for mode: String in ["dark", "light"]:
		theme_manager.set_mode(mode, false)
		var packed := load("res://game/tasks/task_04_url/play.tscn") as PackedScene
		var challenge := packed.instantiate()
		challenge.theme = theme_manager.current_theme()
		root.add_child(challenge)
		await process_frame
		await process_frame
		var initial := root.get_texture().get_image()
		initial.save_png("user://task_04_%s_initial.png" % mode)
		print("saved ", mode, " initial ", initial.get_size())

		challenge._answer(challenge._cases[0].is_phishing)
		await process_frame
		await process_frame
		var feedback := root.get_texture().get_image()
		feedback.save_png("user://task_04_%s_feedback.png" % mode)
		print("saved ", mode, " feedback ", feedback.get_size())
		challenge.queue_free()
		await process_frame
	theme_manager.set_mode("dark", false)
	quit()

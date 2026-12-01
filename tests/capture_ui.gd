extends SceneTree

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	var packed := load("res://game/tasks/task_04_url/play.tscn") as PackedScene
	var challenge := packed.instantiate()
	root.add_child(challenge)
	await process_frame
	await process_frame
	var initial := root.get_texture().get_image()
	initial.save_png("user://task_04_initial.png")
	print("saved initial ", initial.get_size())

	challenge._answer(challenge._cases[0].is_phishing)
	await process_frame
	await process_frame
	var feedback := root.get_texture().get_image()
	feedback.save_png("user://task_04_feedback.png")
	print("saved feedback ", feedback.get_size())
	quit()

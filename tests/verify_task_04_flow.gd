extends SceneTree

const PLAY_SCENE := "res://game/tasks/task_04_url/play.tscn"

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	var failures := 0
	await process_frame

	var game_state := root.get_node_or_null("GameState")
	if game_state == null:
		printerr("FAIL: GameState autoload is missing")
		quit(1)
		return

	var old_coins: int = game_state.coins
	var old_completed: Dictionary = game_state.completed_tasks.duplicate(true)
	var old_scores: Dictionary = game_state.best_scores.duplicate(true)
	var old_result: Dictionary = game_state.last_result.duplicate(true)
	game_state.completed_tasks.erase("task_04_url")
	game_state.best_scores.erase("task_04_url")

	var packed := load(PLAY_SCENE) as PackedScene
	var play := packed.instantiate()
	root.add_child(play)
	await process_frame

	for index in range(play._cases.size()):
		play._answer(play._cases[index].is_phishing)
		play._on_next_pressed()

	await process_frame

	var result: Dictionary = game_state.last_result
	if int(result.get("correct", 0)) != 10:
		printerr("FAIL: perfect flow did not record 10 correct answers")
		failures += 1
	if int(result.get("total", 0)) != 10:
		printerr("FAIL: perfect flow did not record 10 total answers")
		failures += 1
	if int(result.get("reward", 0)) != 70:
		printerr("FAIL: perfect flow reward should be 70")
		failures += 1
	var answers: Array = result.get("answers", [])
	if answers.size() != 10:
		printerr("FAIL: perfect flow did not retain all answers")
		failures += 1
	if not game_state.completed_tasks.has("task_04_url"):
		printerr("FAIL: task_04_url completion was not recorded")
		failures += 1

	game_state.coins = old_coins
	game_state.completed_tasks = old_completed
	game_state.best_scores = old_scores
	game_state.last_result = old_result
	game_state._save_progress()

	print("task 04 flow failures: ", failures)
	quit(1 if failures else 0)

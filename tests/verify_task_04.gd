extends SceneTree

const PLAY_SCENE := "res://game/tasks/task_04_url/play.tscn"
const RESULT_SCENE := "res://game/tasks/task_04_url/result.tscn"

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	var failures := 0

	var packed := load(PLAY_SCENE) as PackedScene
	if packed == null:
		printerr("FAIL: play scene did not load")
		quit(1)
		return

	var challenge := packed.instantiate()
	root.add_child(challenge)
	await process_frame

	if challenge._cases.size() != 10:
		printerr("FAIL: expected 10 URL cases, got %d" % challenge._cases.size())
		failures += 1

	var expected_phishing := [false, true, false, true, false, false, true, false, true, true]
	var expected_domains := [
		"google.com", "goog1e.com", "amazon.com", "order-support.net", "github.com",
		"netflix.com", "account-billing.com", "microsoftonline.com", "security-check.info", "arnazon.com",
	]
	for index in range(mini(challenge._cases.size(), expected_phishing.size())):
		if challenge._cases[index].is_phishing != expected_phishing[index]:
			printerr("FAIL: unexpected verdict for case %d" % index)
			failures += 1
		if challenge._cases[index].registered_domain != expected_domains[index]:
			printerr("FAIL: unexpected registered domain for case %d" % index)
			failures += 1
		if challenge._cases[index].host.is_empty():
			printerr("FAIL: case %d has no host" % index)
			failures += 1
		if challenge._cases[index].registered_domain.is_empty():
			printerr("FAIL: case %d has no registered domain" % index)
			failures += 1
		if challenge._cases[index].page_title.is_empty():
			printerr("FAIL: case %d has no page title" % index)
			failures += 1
		if challenge._cases[index].explanation.is_empty():
			printerr("FAIL: case %d has no explanation" % index)
			failures += 1

	challenge._answer(challenge._cases[0].is_phishing)
	if challenge._correct != 1:
		printerr("FAIL: a correct answer did not increase the score")
		failures += 1
	if not challenge.feedback_overlay.visible:
		printerr("FAIL: feedback overlay did not appear")
		failures += 1
	if challenge._answers.size() != 1:
		printerr("FAIL: answer result was not recorded")
		failures += 1
	if not challenge.legit_button.disabled or not challenge.phishing_button.disabled:
		printerr("FAIL: answer buttons were not locked after answering")
		failures += 1

	challenge.queue_free()
	await process_frame

	if not ResourceLoader.exists(RESULT_SCENE):
		printerr("FAIL: result scene is missing")
		failures += 1

	var game_state := root.get_node_or_null("GameState")
	if game_state != null:
		var old_coins: int = game_state.coins
		var old_completed: Dictionary = game_state.completed_tasks.duplicate(true)
		var old_scores: Dictionary = game_state.best_scores.duplicate(true)
		var old_result: Dictionary = game_state.last_result.duplicate(true)

		var test_task_id := "test_task_04_%d" % Time.get_ticks_msec()
		var reward: int = game_state.complete_task(test_task_id, 3, 5, [])
		if reward != 35:
			printerr("FAIL: first-clear reward should be 35, got %d" % reward)
			failures += 1
		if game_state.coins != old_coins + 35:
			printerr("FAIL: credits were not added")
			failures += 1
		if not game_state.completed_tasks.has(test_task_id):
			printerr("FAIL: task completion was not recorded")
			failures += 1

		var saved_coins: int = game_state.coins
		game_state.coins = -1
		game_state._load_progress()
		if game_state.coins != saved_coins:
			printerr("FAIL: saved credits did not reload")
			failures += 1

		game_state.coins = old_coins
		game_state.completed_tasks = old_completed
		game_state.best_scores = old_scores
		game_state.last_result = old_result
		game_state._save_progress()

	print("task 04 failures: ", failures)
	quit(1 if failures else 0)

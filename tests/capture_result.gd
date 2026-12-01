extends SceneTree

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	await process_frame
	var theme_manager := root.get_node("/root/ThemeManager")
	theme_manager.set_mode("dark", false)
	var game_state := root.get_node_or_null("GameState")
	if game_state != null:
		game_state.coins = 65
		game_state.last_result = {
			"task_id": "task_04_url",
			"correct": 9,
			"total": 10,
			"reward": 65,
			"first_clear": true,
			"best_score": 9,
			"answers": [
				{"url": "https://accounts.google.com/signin", "is_phishing": false, "correct": true, "clue": "The registered domain is google.com."},
				{"url": "https://goog1e.com/security", "is_phishing": true, "correct": true, "clue": "The letter l is replaced by the digit 1."},
				{"url": "https://www.amazon.com/orders", "is_phishing": false, "correct": true, "clue": "The registered domain is amazon.com."},
				{"url": "https://amazon.com.order-support.net/track", "is_phishing": true, "correct": false, "clue": "Read the domain from the right: order-support.net."},
				{"url": "https://github.com/ANZUELO-PhishSim", "is_phishing": false, "correct": true, "clue": "The registered domain is github.com."},
				{"url": "https://www.netflix.com/account", "is_phishing": false, "correct": true, "clue": "The registered domain is netflix.com."},
				{"url": "https://netflix.account-billing.com/update", "is_phishing": true, "correct": true, "clue": "The registered domain is account-billing.com."},
				{"url": "https://login.microsoftonline.com/common/oauth2/authorize", "is_phishing": false, "correct": true, "clue": "The registered domain is microsoftonline.com."},
				{"url": "https://microsoft.com.security-check.info/verify", "is_phishing": true, "correct": true, "clue": "The registered domain is security-check.info."},
				{"url": "https://www.arnazon.com/orders", "is_phishing": true, "correct": true, "clue": "Look closely: arnazon, not amazon."},
			],
		}
	var packed := load("res://game/tasks/task_04_url/result.tscn") as PackedScene
	var screen := packed.instantiate()
	screen.theme = theme_manager.current_theme()
	root.add_child(screen)
	await process_frame
	await process_frame
	var image := root.get_texture().get_image()
	image.save_png("user://task_04_result.png")
	print("saved result ", image.get_size())
	quit()

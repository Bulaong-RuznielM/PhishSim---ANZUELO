extends SceneTree

const SCENES := [
	"res://game/menu/menu.tscn",
	"res://game/hub/hub.tscn",
	"res://game/tasks/task_screen.tscn",
	"res://game/settings/settings.tscn",
	"res://game/upgrades/upgrades.tscn",
	"res://game/training/training.tscn",
	"res://game/story/story_01.tscn",
	"res://game/story/story_07.tscn",
	"res://game/tutorial/tutorial_01_intro.tscn",
	"res://game/tutorial/tutorial_05_final.tscn",
]

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	var failures := 0
	await process_frame

	for path: String in SCENES:
		var packed := load(path) as PackedScene
		if packed == null:
			printerr("FAIL: could not load %s" % path)
			failures += 1
			continue
		var screen := packed.instantiate()
		root.add_child(screen)
		await process_frame
		screen.free()

	var menu := (load("res://game/menu/menu.tscn") as PackedScene).instantiate()
	root.add_child(menu)
	await process_frame
	if menu.find_child("PlayButton", true, false) == null:
		printerr("FAIL: main menu has no Start button")
		failures += 1
	var game_state := root.get_node("/root/GameState")
	if game_state.settings_return_scene != "res://game/menu/menu.tscn":
		printerr("FAIL: menu did not set the settings return scene")
		failures += 1
	menu.free()

	var theme_manager := root.get_node("/root/ThemeManager")
	if theme_manager.current_theme() == null:
		printerr("FAIL: theme manager has no active theme")
		failures += 1

	var hub := (load("res://game/hub/hub.tscn") as PackedScene).instantiate()
	root.add_child(hub)
	await process_frame
	if hub.get_node_or_null("%TaskProgress") == null:
		printerr("FAIL: hub has no task progress bar")
		failures += 1
	if hub.get_node_or_null("%ProgressTitle") == null:
		printerr("FAIL: hub has no progress title")
		failures += 1
	hub.free()

	var settings := (load("res://game/settings/settings.tscn") as PackedScene).instantiate()
	root.add_child(settings)
	await process_frame
	if settings.find_child("DarkModeButton", true, false) == null:
		printerr("FAIL: settings has no dark-mode button")
		failures += 1
	if settings.find_child("LightModeButton", true, false) == null:
		printerr("FAIL: settings has no light-mode button")
		failures += 1
	settings.free()

	game_state.settings_return_scene = "res://game/menu/menu.tscn"
	var pregame_settings := (load("res://game/settings/settings.tscn") as PackedScene).instantiate()
	root.add_child(pregame_settings)
	await process_frame
	var pregame_nav := pregame_settings.find_child("NavGroup", true, false) as Control
	if pregame_nav != null and pregame_nav.visible:
		printerr("FAIL: settings opened from the menu exposes in-game navigation")
		failures += 1
	pregame_settings.free()
	game_state.settings_return_scene = "res://game/hub/hub.tscn"

	var training := (load("res://game/training/training.tscn") as PackedScene).instantiate()
	root.add_child(training)
	await process_frame
	if training.find_child("StoryButton", true, false) == null:
		printerr("FAIL: training has no story button")
		failures += 1
	if training.find_child("TutorialButton", true, false) == null:
		printerr("FAIL: training has no tutorial button")
		failures += 1
	training.free()

	var tasks := (load("res://game/tasks/task_screen.tscn") as PackedScene).instantiate()
	root.add_child(tasks)
	await process_frame
	if tasks.get_node("%Rows").get_child_count() < 4:
		printerr("FAIL: task selector did not build task rows")
		failures += 1
	tasks.free()

	var story_one := (load("res://game/story/story_01.tscn") as PackedScene).instantiate()
	root.add_child(story_one)
	await process_frame
	if not story_one.next_scene.ends_with("story_02.tscn"):
		printerr("FAIL: story 01 does not continue to story 02")
		failures += 1
	story_one.free()

	var story_seven := (load("res://game/story/story_07.tscn") as PackedScene).instantiate()
	root.add_child(story_seven)
	await process_frame
	if not story_seven.next_scene.is_empty():
		printerr("FAIL: final story slide should hand off to the tutorial")
		failures += 1
	story_seven.free()

	var tutorial_one := (load("res://game/tutorial/tutorial_01_intro.tscn") as PackedScene).instantiate()
	root.add_child(tutorial_one)
	await process_frame
	if not tutorial_one.next_scene.ends_with("tutorial_02_upgrades.tscn"):
		printerr("FAIL: tutorial 01 does not continue to tutorial 02")
		failures += 1
	tutorial_one.free()

	var tutorial_final := (load("res://game/tutorial/tutorial_05_final.tscn") as PackedScene).instantiate()
	root.add_child(tutorial_final)
	await process_frame
	if not tutorial_final.is_final:
		printerr("FAIL: tutorial 05 is not marked final")
		failures += 1
	tutorial_final.free()

	if load("res://game/boot/intro.tscn") as PackedScene == null:
		printerr("FAIL: intro scene is missing")
		failures += 1

	var audio := root.get_node_or_null("AudioPlayer")
	if audio != null:
		audio.stop()
		audio.stream = null

	print("ui shell failures: ", failures)
	quit(1 if failures else 0)

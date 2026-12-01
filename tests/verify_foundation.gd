extends SceneTree

const GAME_STATE_SCRIPT := preload("res://game/core/game_state.gd")

const ACTIVE_SCENES := [
	"res://game/boot/main.tscn",
	"res://game/boot/intro.tscn",
	"res://game/menu/menu.tscn",
	"res://game/hub/hub.tscn",
	"res://game/tasks/task_screen.tscn",
	"res://game/tasks/task_carousel.tscn",
	"res://game/settings/settings.tscn",
	"res://game/upgrades/upgrades.tscn",
	"res://game/story/story_01.tscn",
	"res://game/story/story_02.tscn",
	"res://game/story/story_03.tscn",
	"res://game/story/story_04.tscn",
	"res://game/story/story_05.tscn",
	"res://game/story/story_06.tscn",
	"res://game/story/story_07.tscn",
	"res://game/tutorial/tutorial_01_intro.tscn",
	"res://game/tutorial/tutorial_02_upgrades.tscn",
	"res://game/tutorial/tutorial_03_tasks.tscn",
	"res://game/tutorial/tutorial_04_settings.tscn",
	"res://game/tutorial/tutorial_05_final.tscn",
	"res://game/tasks/task_01_popups/briefing.tscn",
	"res://game/tasks/task_01_popups/challenge.tscn",
	"res://game/tasks/task_01_popups/debrief.tscn",
	"res://game/tasks/task_02_email/briefing.tscn",
	"res://game/tasks/task_02_email/inbox.tscn",
	"res://game/tasks/task_02_email/email_scam.tscn",
	"res://game/tasks/task_02_email/email_legit.tscn",
	"res://game/tasks/task_02_email/result_agree.tscn",
	"res://game/tasks/task_02_email/result_report.tscn",
	"res://game/tasks/task_02_email/debrief.tscn",
	"res://game/tasks/task_03_sms/briefing.tscn",
	"res://game/tasks/task_03_sms/challenge.tscn",
	"res://game/tasks/task_03_sms/result_win.tscn",
	"res://game/tasks/task_03_sms/result_lose.tscn",
	"res://game/tasks/task_03_sms/debrief.tscn",
	"res://game/tasks/task_04_url/briefing.tscn",
	"res://game/tasks/task_04_url/challenge.tscn",
	"res://game/tasks/task_04_url/url_01.tscn",
	"res://game/tasks/task_04_url/url_02.tscn",
	"res://game/tasks/task_04_url/url_03.tscn",
	"res://game/tasks/task_04_url/url_04.tscn",
	"res://game/tasks/task_04_url/url_05.tscn",
	"res://game/tasks/task_04_url/result.tscn",
	"res://game/tasks/task_04_url/debrief.tscn",
]

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	var failures := 0

	if ProjectSettings.get_setting("application/run/main_scene") != "res://game/boot/main.tscn":
		printerr("FAIL: main scene is not game/boot/main.tscn")
		failures += 1

	for autoload_name: String in ["GameState", "AudioPlayer"]:
		var autoload_value: Variant = ProjectSettings.get_setting("autoload/%s" % autoload_name)
		if autoload_value == null or String(autoload_value).is_empty():
			printerr("FAIL: missing autoload %s" % autoload_name)
			failures += 1

	for removed_autoload: String in ["Global", "TaskGlobal", "GlobalData"]:
		if ProjectSettings.get_setting("autoload/%s" % removed_autoload) != null:
			printerr("FAIL: removed autoload still registered: %s" % removed_autoload)
			failures += 1

	for path: String in ACTIVE_SCENES:
		if not ResourceLoader.exists(path):
			printerr("FAIL: missing scene %s" % path)
			failures += 1
			continue
		var packed := load(path) as PackedScene
		if packed == null:
			printerr("FAIL: scene did not load %s" % path)
			failures += 1

	var state: Node = GAME_STATE_SCRIPT.new()
	state.ads = 7
	state.task_2_interact["Email1Task"] = true
	state.task_2_remove_task["Email1Task"] = true
	state.task_4_interact["1st URL"] = true
	state.task_4_remove_task["1st URL"] = true
	state.reset_var()
	if state.ads != 0 or not state.task_2_interact.is_empty() or not state.task_2_remove_task.is_empty() or not state.task_4_interact.is_empty() or not state.task_4_remove_task.is_empty():
		printerr("FAIL: GameState.reset_var did not clear run data")
		failures += 1
	state.free()

	print("foundation failures: ", failures)
	quit(1 if failures else 0)

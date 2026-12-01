extends McpTestSuite

const GAME_STATE_SCRIPT := preload("res://game/core/game_state.gd")
const MAIN_SCENE := "res://game/boot/main.tscn"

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

func suite_name() -> String:
	return "foundation"

func test_main_scene_loads() -> void:
	var packed := load(MAIN_SCENE) as PackedScene
	assert_true(packed != null, "Main scene should load as a PackedScene")

func test_active_scenes_exist() -> void:
	for path: String in ACTIVE_SCENES:
		assert_true(ResourceLoader.exists(path), "Missing active scene: %s" % path)

func test_game_state_reset_clears_run_data() -> void:
	var state: Node = GAME_STATE_SCRIPT.new()
	state.ads = 7
	state.task_2_interact["Email1Task"] = true
	state.task_2_remove_task["Email1Task"] = true
	state.task_4_interact["1st URL"] = true
	state.task_4_remove_task["1st URL"] = true

	state.reset_var()

	assert_eq(state.ads, 0)
	assert_true(state.task_2_interact.is_empty())
	assert_true(state.task_2_remove_task.is_empty())
	assert_true(state.task_4_interact.is_empty())
	assert_true(state.task_4_remove_task.is_empty())
	state.free()

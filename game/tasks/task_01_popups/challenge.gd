extends Node2D

var second_finish: int = 20
var second_game_time: int = 0
var ads_limit = 6

func spawn_popup() -> void:
	GameState.ads += 1
	$TimerGameSecond.wait_time -= 0.0081

	# List of available ads scenes
	var ads_list = [
		preload("res://game/tasks/task_01_popups/popups/popup_02.tscn"),
		preload("res://game/tasks/task_01_popups/popups/popup_03.tscn"),
		preload("res://game/tasks/task_01_popups/popups/popup_04.tscn"),
		preload("res://game/tasks/task_01_popups/popups/popup_05.tscn"),
		preload("res://game/tasks/task_01_popups/popups/popup_06.tscn"),
		preload("res://game/tasks/task_01_popups/popups/popup_07.tscn"),
		preload("res://game/tasks/task_01_popups/popups/popup_08.tscn")
	]

	# Randomly pick an ad scene from the list
	var random_ad_scene = ads_list[randi() % ads_list.size()]

	# Instantiate and position the ad popup
	var new_popup = random_ad_scene.instantiate()
	%PopUpSpawnLocation.progress_ratio = randf()
	new_popup.global_position = %PopUpSpawnLocation.global_position
	add_child(new_popup)


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://game/tasks/task_screen.tscn")
	GameState.ads = 0

func if_ads_more_than(max_ads: int) -> void:
	if GameState.ads >= max_ads:
		spawn_popup()

func is_lose(max_ads: int) -> bool:
	return GameState.ads >= (max_ads)

func _on_timer_main_timeout() -> void:
	spawn_popup()
	if_ads_more_than(ads_limit)

func _on_timer_ads_counter_timeout() -> void:
	$ADNumber.text = "No. of ADS: " + str(GameState.ads)
	$TimeLeft.text = "Time Left: " + str(second_finish - second_game_time)

func _on_timer_game_second_timeout() -> void:
	second_game_time += 1
	if second_game_time >= second_finish:
		if is_lose(ads_limit):
			get_tree().change_scene_to_file("res://game/tasks/task_01_popups/debrief.tscn") # Lose condition
		else:
			get_tree().change_scene_to_file("res://game/tasks/task_01_popups/debrief.tscn") # Win condition

		GameState.ads = 0

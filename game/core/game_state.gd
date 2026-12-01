# res://game/core/game_state.gd
extends Node

## Cross-scene run state and the small persistent progression layer used by
## the first complete task slice.

signal coins_changed(total: int)

const SAVE_PATH := "user://progress.cfg"

var coins: int = 0
var completed_tasks: Dictionary = {}
var best_scores: Dictionary = {}
var last_result: Dictionary = {}
var settings_return_scene := "res://game/hub/hub.tscn"

var ads: int = 0
var task_2_remove_task: Dictionary = {}
var task_2_interact: Dictionary = {}
var task_2_interact_email_button: String = ""

func _ready() -> void:
	_load_progress()

func reset_var() -> void:
	ads = 0
	task_2_remove_task.clear()
	task_2_interact.clear()
	task_2_interact_email_button = ""

func complete_task(task_id: String, correct: int, total: int, answers: Array = []) -> int:
	var first_clear := not bool(completed_tasks.get(task_id, false))
	var reward := correct * 5
	if first_clear:
		reward += 20

	coins += reward
	completed_tasks[task_id] = true
	best_scores[task_id] = maxi(int(best_scores.get(task_id, 0)), correct)
	last_result = {
		"task_id": task_id,
		"correct": correct,
		"total": total,
		"reward": reward,
		"first_clear": first_clear,
		"best_score": best_scores[task_id],
		"answers": answers,
	}
	_save_progress()
	coins_changed.emit(coins)
	return reward

func add_coins(amount: int) -> void:
	if amount == 0:
		return
	coins += amount
	_save_progress()
	coins_changed.emit(coins)

func reset_progress() -> void:
	coins = 0
	completed_tasks.clear()
	best_scores.clear()
	last_result.clear()
	_save_progress()
	coins_changed.emit(coins)

func _load_progress() -> void:
	var config := ConfigFile.new()
	if config.load(SAVE_PATH) != OK:
		return

	coins = int(config.get_value("progress", "coins", 0))
	var loaded_completed: Variant = config.get_value("progress", "completed_tasks", {})
	var loaded_scores: Variant = config.get_value("progress", "best_scores", {})
	if loaded_completed is Dictionary:
		completed_tasks = loaded_completed
	if loaded_scores is Dictionary:
		best_scores = loaded_scores

func _save_progress() -> void:
	var config := ConfigFile.new()
	config.set_value("progress", "coins", coins)
	config.set_value("progress", "completed_tasks", completed_tasks)
	config.set_value("progress", "best_scores", best_scores)
	config.save(SAVE_PATH)

## Legacy social-profile data used by game/legacy/profile_finder.
## Keep it out of the active flow until that challenge is rebuilt.
var users = {
	"0": {
		"%user%status": "Real",
		"%user%profile": "1",
		"%user%banner": "1",
		"%user%": "Alice",
		"%@username%": "@alice",
		"%user%intro": "Exploring the world of code.",
		"%user%info": "Loves open-source projects.",
		"%user%check": "True",
		"%user%commentnumber": "2",
		"%user%blocks": {
			"0": {
				"comment": "Just started a new project!",
				"reply": "50",
				"repost": "20",
				"like": "150"
			},
			"1": {
				"comment": "Looking for collaborators.",
				"reply": "30",
				"repost": "10",
				"like": "100"
			}
		}
	},
	"1": {
		"%user%status": "Real",
		"%user%profile": "2",
		"%user%banner": "2",
		"%user%": "Bob",
		"%@username%": "@bob",
		"%user%intro": "Tech enthusiast.",
		"%user%info": "Enjoys building gadgets.",
		"%user%check": "False",
		"%user%commentnumber": "1",
		"%user%blocks": {
			"0": {
				"comment": "Check out my latest invention!",
				"reply": "40",
				"repost": "15",
				"like": "120"
			}
		}
	},
	"2": {
		"%user%status": "Real",
		"%user%profile": "3",
		"%user%banner": "3",
		"%user%": "Charlie",
		"%@username%": "@charlie",
		"%user%intro": "Music is life.",
		"%user%info": "Plays multiple instruments.",
		"%user%check": "True",
		"%user%commentnumber": "3",
		"%user%blocks": {
			"0": {
				"comment": "Just released a new track!",
				"reply": "60",
				"repost": "25",
				"like": "200"
			},
			"1": {
				"comment": "Live performance tonight.",
				"reply": "80",
				"repost": "30",
				"like": "250"
			},
			"2": {
				"comment": "Looking for a drummer.",
				"reply": "20",
				"repost": "10",
				"like": "90"
			}
		}
	},
	"3": {
		"%user%status": "Real",
		"%user%profile": "4",
		"%user%banner": "4",
		"%user%": "Diana",
		"%@username%": "@diana",
		"%user%intro": "Avid reader and writer.",
		"%user%info": "Published author.",
		"%user%check": "True",
		"%user%commentnumber": "2",
		"%user%blocks": {
			"0": {
				"comment": "My new book is out now!",
				"reply": "70",
				"repost": "35",
				"like": "300"
			},
			"1": {
				"comment": "Hosting a writing workshop.",
				"reply": "50",
				"repost": "20",
				"like": "180"
			}
		}
	},
	"4": {
		"%user%status": "Real",
		"%user%profile": "5",
		"%user%banner": "5",
		"%user%": "Ethan",
		"%@username%": "@ethan",
		"%user%intro": "Fitness fanatic.",
		"%user%info": "Personal trainer.",
		"%user%check": "False",
		"%user%commentnumber": "1",
		"%user%blocks": {
			"0": {
				"comment": "Join my fitness challenge!",
				"reply": "90",
				"repost": "40",
				"like": "350"
			}
		}
	},
	"5": {
		"%user%status": "Real",
		"%user%profile": "6",
		"%user%banner": "6",
		"%user%": "Fiona",
		"%@username%": "@fiona",
		"%user%intro": "Travel blogger.",
		"%user%info": "Sharing my adventures.",
		"%user%check": "True",
		"%user%commentnumber": "3",
		"%user%blocks": {
			"0": {
				"comment": "Exploring the mountains.",
				"reply": "100",
				"repost": "50",
				"like": "400"
			},
			"1": {
				"comment": "City lights at night.",
				"reply": "80",
				"repost": "30",
				"like": "320"
			},
			"2": {
				"comment": "Beach vibes.",
				"reply": "60",
				"repost": "25",
				"like": "280"
			}
		}
	},
	"6": {
		"%user%status": "Real",
		"%user%profile": "7",
		"%user%banner": "7",
		"%user%": "George",
		"%@username%": "@george",
		"%user%intro": "Food lover.",
		"%user%info": "Chef and recipe creator.",
		"%user%check": "False",
		"%user%commentnumber": "2",
		"%user%blocks": {
			"0": {
				"comment": "New recipe: Spaghetti Carbonara.",
				"reply": "110",
				"repost": "45",
				"like": "420"
			},
			"1": {
				"comment": "Tips for perfecting your steak.",
				"reply": "90",
				"repost": "35",
				"like": "380"
			}
		}
	},
	"7": {
		"%user%status": "Real",
		"%user%profile": "8",
		"%user%banner": "8",
		"%user%": "Hannah",
		"%@username%": "@hannah",
		"%user%intro": "Fashion enthusiast.",
		"%user%info": "Stylist and designer.",
		"%user%check": "True",
		"%user%commentnumber": "1",
		"%user%blocks": {
			"0": {
				"comment": "Summer collection launch!",
				"reply": "120",
				"repost": "50",
				"like": "450"
			}
		}
	},
	 "8": {
		"%user%status": "Real",
		"%user%profile": "9",
		"%user%banner": "9",
		"%user%": "Irene",
		"%@username%": "@irene",
		"%user%intro": "Nature photographer.",
		"%user%info": "Capturing the beauty of the outdoors.",
		"%user%check": "True",
		"%user%commentnumber": "2",
		"%user%blocks": {
			"0": {
				"comment": "Sunset over the hills.",
				"reply": "130",
				"repost": "60",
				"like": "500"
			},
			"1": {
				"comment": "Morning dew on leaves.",
				"reply": "110",
				"repost": "55",
				"like": "460"
			}
		}
	},
	"9": {
		"%user%status": "Real",
		"%user%profile": "10",
		"%user%banner": "10",
		"%user%": "Jack",
		"%@username%": "@jack",
		"%user%intro": "Gaming streamer.",
		"%user%info": "Live every evening.",
		"%user%check": "False",
		"%user%commentnumber": "1",
		"%user%blocks": {
			"0": {
				"comment": "Join me for a new adventure tonight!",
				"reply": "140",
				"repost": "65",
				"like": "520"
			}
		}
	}
}
# Dictionary containing power-up data
var power_ups = {
	0: {
		"Name": "Firewall Shield",
		"Description": "Blocks one phishing attack automatically."
	},
	1: {
		"Name": "Phish Finder",
		"Description": "Highlights phishing links for 10 seconds."
	},
	2: {
		"Name": "Email Analyzer",
		"Description": "Shows detailed sender information to detect suspicious emails."
	},
	3: {
		"Name": "Time Freeze",
		"Description": "Pauses all incoming emails for 5 seconds to analyze threats."
	},
	4: {
		"Name": "Trusted Contacts",
		"Description": "Marks emails from verified senders as safe automatically."
	},
	5: {
		"Name": "Decryption Key",
		"Description": "Decodes hidden text in suspicious links or attachments."
	},
	6: {
		"Name": "Anti-Malware Drone",
		"Description": "Scans and neutralizes malicious attachments instantly."
	},
	7: {
		"Name": "Security Quiz Boost",
		"Description": "Provides hints for identifying phishing characteristics in emails."
	},
	8: {
		"Name": "Link Validator",
		"Description": "Displays the true URL behind shortened links or disguised text."
	},
	9: {
		"Name": "Double Verification",
		"Description": "Prompts a second opinion for risky actions, reducing errors."
	}
}

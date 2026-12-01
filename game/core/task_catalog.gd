class_name TaskCatalog
extends RefCounted

const TASKS: Array[Dictionary] = [
	{
		"id": "task_01_popups",
		"number": "01",
		"title": "Pop-up Defense",
		"description": "Close the fake pop-ups before they take over.",
		"scene": "res://game/tasks/task_01_popups/briefing.tscn",
	},
	{
		"id": "task_02_email",
		"number": "02",
		"title": "Email Triage",
		"description": "Sort legitimate messages from phishing attempts.",
		"scene": "res://game/tasks/task_02_email/briefing.tscn",
	},
	{
		"id": "task_03_sms",
		"number": "03",
		"title": "SMS Triage",
		"description": "Check the messages and spot the suspicious ones.",
		"scene": "res://game/tasks/task_03_sms/briefing.tscn",
	},
	{
		"id": "task_04_url",
		"number": "04",
		"title": "URL Analysis",
		"description": "Inspect ten links and identify the phishing URLs.",
		"scene": "res://game/tasks/task_04_url/briefing.tscn",
	},
]

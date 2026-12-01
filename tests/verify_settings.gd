extends SceneTree

const SETTINGS_PATH := "user://settings.cfg"
const BACKUP_PATH := "user://settings_verify_backup.cfg"

func _init() -> void:
	call_deferred("_run")

func _run() -> void:
	var failures := 0
	await process_frame

	var had_file := FileAccess.file_exists(SETTINGS_PATH)
	if had_file:
		DirAccess.copy_absolute(
			ProjectSettings.globalize_path(SETTINGS_PATH),
			ProjectSettings.globalize_path(BACKUP_PATH),
		)

	var seed_config := ConfigFile.new()
	seed_config.set_value("appearance", "mode", "dark")
	seed_config.set_value("audio", "master", 0.4)
	seed_config.set_value("audio", "music", 0.7)
	seed_config.set_value("audio", "sfx", 0.9)
	seed_config.set_value("display", "vsync", true)
	seed_config.set_value("display", "max_fps", 60)
	seed_config.save(SETTINGS_PATH)

	var display_manager: Node = root.get_node("/root/DisplayManager")
	display_manager.set_vsync(false)
	display_manager.set_max_fps(30)

	var check := ConfigFile.new()
	if check.load(SETTINGS_PATH) != OK:
		printerr("FAIL: settings file could not be reloaded")
		failures += 1
	else:
		if String(check.get_value("appearance", "mode", "")) != "dark":
			printerr("FAIL: display save erased the appearance section")
			failures += 1
		if not is_equal_approx(float(check.get_value("audio", "master", -1.0)), 0.4):
			printerr("FAIL: display save erased the audio section")
			failures += 1
		if not is_equal_approx(float(check.get_value("audio", "music", -1.0)), 0.7):
			printerr("FAIL: display save erased the music value")
			failures += 1
		if bool(check.get_value("display", "vsync", true)):
			printerr("FAIL: display vsync value was not written")
			failures += 1
		if int(check.get_value("display", "max_fps", 0)) != 30:
			printerr("FAIL: display frame limit was not written")
			failures += 1

	if int(SettingsStore.get_value("audio", "sfx", 0.0) * 10.0) != 9:
		printerr("FAIL: SettingsStore did not read the audio section")
		failures += 1

	if had_file:
		DirAccess.copy_absolute(
			ProjectSettings.globalize_path(BACKUP_PATH),
			ProjectSettings.globalize_path(SETTINGS_PATH),
		)
		DirAccess.remove_absolute(ProjectSettings.globalize_path(BACKUP_PATH))
	else:
		DirAccess.remove_absolute(ProjectSettings.globalize_path(SETTINGS_PATH))

	print("settings failures: ", failures)
	quit(1 if failures else 0)

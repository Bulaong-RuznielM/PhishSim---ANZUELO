class_name SettingsStore
extends RefCounted

## Single writer for user://settings.cfg. Every save loads the existing file
## first, so audio, display, and appearance sections cannot erase each other.

const PATH := "user://settings.cfg"

static func get_value(section: String, key: String, default: Variant) -> Variant:
	var config := ConfigFile.new()
	if config.load(PATH) != OK:
		return default
	return config.get_value(section, key, default)

static func set_value(section: String, key: String, value: Variant) -> void:
	set_values(section, {key: value})

static func set_values(section: String, values: Dictionary) -> void:
	var config := ConfigFile.new()
	config.load(PATH)
	for key: String in values:
		config.set_value(section, key, values[key])
	config.save(PATH)

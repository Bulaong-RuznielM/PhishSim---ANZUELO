extends Control

## Tints a monochrome icon with the active theme accent. Attach to TextureRect
## or TextureButton nodes instead of hard-coding a modulate colour in scenes.

func _ready() -> void:
	ThemeManager.mode_changed.connect(_refresh)
	_refresh()

func _refresh() -> void:
	modulate = ThemeManager.accent_color()

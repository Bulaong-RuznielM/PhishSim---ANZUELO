extends Control

## Theme-aware desktop wallpaper drawn at runtime. Keeping it procedural means
## the wallpaper follows the active theme without shipping a second image set.

const DARK_BASE := Color("#10161E")
const DARK_GLOW := Color("#16212C")
const DARK_WAVE := Color("#1B2836")
const DARK_ACCENT := Color("#2F7FE0")
const DARK_GRID := Color("#2A3A4C")

const LIGHT_BASE := Color("#E9E6DE")
const LIGHT_GLOW := Color("#DDE3EA")
const LIGHT_WAVE := Color("#DDD8CE")
const LIGHT_ACCENT := Color("#0F6CBD")
const LIGHT_GRID := Color("#C8C6C4")

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	ThemeManager.mode_changed.connect(_on_mode_changed)
	resized.connect(queue_redraw)

func _on_mode_changed(_mode: String) -> void:
	queue_redraw()

func _draw() -> void:
	var area := Rect2(Vector2.ZERO, size)
	if area.size.x <= 0.0 or area.size.y <= 0.0:
		return

	var dark := ThemeManager.is_dark()
	draw_rect(area, DARK_BASE if dark else LIGHT_BASE)

	# Broad, low-contrast shapes keep the desktop calm behind the windows.
	draw_circle(Vector2(size.x * 0.10, size.y * 1.02), size.y * 0.62, DARK_GLOW if dark else LIGHT_GLOW)
	draw_circle(Vector2(size.x * 0.94, size.y * 0.02), size.y * 0.72, DARK_GLOW if dark else LIGHT_GLOW)

	var wave := PackedVector2Array([
		Vector2(0.0, size.y * 0.74),
		Vector2(size.x * 0.18, size.y * 0.62),
		Vector2(size.x * 0.40, size.y * 0.70),
		Vector2(size.x * 0.62, size.y * 0.88),
		Vector2(size.x, size.y * 0.66),
		Vector2(size.x, size.y),
		Vector2(0.0, size.y),
	])
	draw_colored_polygon(wave, DARK_WAVE if dark else LIGHT_WAVE)

	# A single restrained accent arc, not a neon gradient.
	var accent := DARK_ACCENT if dark else LIGHT_ACCENT
	accent.a = 0.10 if dark else 0.07
	var arc := PackedVector2Array([
		Vector2(-size.x * 0.08, size.y * 0.34),
		Vector2(size.x * 0.18, size.y * 0.18),
		Vector2(size.x * 0.42, size.y * 0.26),
		Vector2(size.x * 0.58, size.y * 0.46),
		Vector2(size.x * 0.82, size.y * 0.52),
		Vector2(size.x * 1.08, size.y * 0.36),
		Vector2(size.x * 1.08, size.y * 0.40),
		Vector2(size.x * 0.82, size.y * 0.56),
		Vector2(size.x * 0.57, size.y * 0.50),
		Vector2(size.x * 0.41, size.y * 0.30),
		Vector2(size.x * 0.18, size.y * 0.22),
		Vector2(-size.x * 0.08, size.y * 0.38),
	])
	draw_colored_polygon(arc, accent)

	var grid := DARK_GRID if dark else LIGHT_GRID
	grid.a = 0.16 if dark else 0.22
	var step := 120.0
	var x := 0.0
	while x <= size.x:
		draw_line(Vector2(x, 0.0), Vector2(x, size.y), grid, 1.0)
		x += step
	var y := 0.0
	while y <= size.y:
		draw_line(Vector2(0.0, y), Vector2(size.x, y), grid, 1.0)
		y += step

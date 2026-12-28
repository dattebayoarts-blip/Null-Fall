extends Control
## Hollow Knight style masks: filled masks are health, empty ones are lost health.

const MASK_W := 26.0
const MASK_H := 30.0
const GAP := 8.0
const FULL := Color("#eef0f7")
const EMPTY := Color("#1a1d2a")
const OUTLINE := Color("#7e88a8")
const EYE := Color("#14161f")

var _current := 5
var _max := 5


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_resize()


# The player calls this whenever its health changes.
func set_health(current: int, maximum: int) -> void:
	_current = current
	_max = maximum
	_resize()
	queue_redraw()


func _resize() -> void:
	custom_minimum_size = Vector2(_max * (MASK_W + GAP) - GAP, MASK_H)
	size = custom_minimum_size


func _draw() -> void:
	for i in _max:
		_draw_mask(Vector2(i * (MASK_W + GAP), 0.0), i < _current)


func _draw_mask(pos: Vector2, filled: bool) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = FULL if filled else EMPTY
	style.border_color = OUTLINE
	style.set_border_width_all(2)
	style.corner_radius_top_left = 10
	style.corner_radius_top_right = 10
	style.corner_radius_bottom_left = 12
	style.corner_radius_bottom_right = 12
	draw_style_box(style, Rect2(pos, Vector2(MASK_W, MASK_H)))
	if filled:
		draw_rect(Rect2(pos + Vector2(6, 10), Vector2(5, 9)), EYE)
		draw_rect(Rect2(pos + Vector2(MASK_W - 11, 10), Vector2(5, 9)), EYE)

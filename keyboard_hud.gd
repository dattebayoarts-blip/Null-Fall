extends Control
## Small on-screen keyboard that lights up the keys you press.

const UNIT := 40.0
const GAP := 5.0
const PAD := 10.0
const ACCENT := Color("f6f7faff")
const KEY_BG := Color("233a79ff")
const KEY_BORDER := Color("000000ff")
const TEXT := Color("a2a8c4ff")


const LAYOUT := [
	{"key": "W",     "action": "Open chest", "x": 1.0, "y": 0.0, "w": 1.0},
	{"key": "A",     "action": "ui_left",    "x": 0.0, "y": 1.0, "w": 1.0},
	{"key": "S",     "action": "",           "x": 1.0, "y": 1.0, "w": 1.0},
	{"key": "D",     "action": "ui_right",   "x": 2.0, "y": 1.0, "w": 1.0},
	{"key": "Shift", "action": "dash",       "x": 0.0, "y": 2.0, "w": 1.5},
	{"key": "Space", "action": "ui_accept",  "x": 1.5, "y": 2.0, "w": 2.5},
	{"key": "Esc",   "action": "ui_cancel",  "x": 4.0, "y": 2.0, "w": 1.0},
]

var _keys: Array[Dictionary] = []


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	
	for k in LAYOUT:
		_add_key(k)


func _add_key(k: Dictionary) -> void:
	
	var style := StyleBoxFlat.new()
	style.bg_color = KEY_BG
	style.border_color = KEY_BORDER
	style.set_border_width_all(1)
	style.set_corner_radius_all(5)

	var width: float = k["w"] * UNIT + (k["w"] - 1.0) * GAP
	var panel := Panel.new()
	panel.add_theme_stylebox_override("panel", style)
	panel.position = Vector2(PAD + k["x"] * (UNIT + GAP), PAD + k["y"] * (UNIT + GAP))
	panel.size = Vector2(width, UNIT)
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(panel)

	var letter := Label.new()
	letter.text = k["key"]
	letter.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	letter.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	letter.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	letter.add_theme_font_size_override("font_size", 13)
	letter.add_theme_color_override("font_color", TEXT)
	letter.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_child(letter)

	_keys.append({"style": style, "action": k["action"], "down": false})


func _process(_delta: float) -> void:
	
	for i in _keys:
		
		if i["action"] == "":
			continue
		
		var down: bool = Input.is_action_pressed(i["action"])
		
		if down != i["down"]:
			i["down"] = down
			var style: StyleBoxFlat = i["style"]
			style.bg_color = ACCENT if down else KEY_BG
			style.border_color = ACCENT if down else KEY_BORDER

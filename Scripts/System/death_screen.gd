extends CanvasLayer

@onready var retry_button: Button = find_children("*", "Button", true, false)[0]

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS  # so the button works while the game is paused
	hide()
	retry_button.pressed.connect(_on_retry_pressed)

func show_screen() -> void:
	show()
	get_tree().paused = true

func _on_retry_pressed() -> void:
	GameState.restore_level_start()
	get_tree().paused = false
	get_tree().reload_current_scene()

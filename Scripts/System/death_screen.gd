extends CanvasLayer

@onready var retry_button: TextureButton = find_child("RetryButton", true, false)

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS  # so the button works while the game is paused
	hide()
	retry_button.pressed.connect(_on_retry_button_pressed)
	
	
func show_screen() -> void:
	show()
	get_tree().paused = true


func _on_retry_button_pressed() -> void:
	GameState.restore_level_start()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/Levels/level_00.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/UI/Menu/Start_screen.tscn")

extends CanvasLayer

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS     # keeps buttons working while paused
	$Control/VBoxContainer/RetryButton.pressed.connect(_on_retry)
	$Control/VBoxContainer/MenuButton.pressed.connect(_on_menu)

func show_death() -> void:
	visible = true
	get_tree().paused = true

func _on_retry() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_quit() -> void:
	get_tree().cange_scene_t0_file("res://Scenes/UI/Start_screen.tscn")
	
func _on_menu() -> void:
	get_tree().paused = false
	#get_tree().change_scene_to_file()   # your menu path

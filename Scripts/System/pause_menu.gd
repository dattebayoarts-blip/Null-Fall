extends CanvasLayer

const Start_SCREEN := "res://Scenes/UI/Start_screen.tscn"

@onready var resume_button: TextureButton = $ColorRect/VBoxContainer/Resume
@onready var new_game_button: TextureButton = $ColorRect/VBoxContainer/New_Game
@onready var quit_button: TextureButton = $ColorRect/VBoxContainer/Quit

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	hide()
	resume_button.pressed.connect(_on_resume_pressed)
	new_game_button.pressed.connect(_on_new_game_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

func _can_pause() -> bool:
	if get_tree().paused:
		return false
	var player := get_tree().get_first_node_in_group("player")
	return player != null and not player.get("is_dead")
	
func pause() -> void:
	get_tree().paused = true
	show()
	resume_button.grab_focus()
	
func resume() -> void:
	get_tree().paused = false
	hide()

func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("ui_cancel"):
		return
	if visible:
		resume()
		get_viewport().set_input_as_handled()
	elif _can_pause():
		pause()
		get_viewport().set_input_as_handled()

func _on_resume_pressed() -> void:
	if has_node("/root/GameState"):
		get_node("/root/GameState").restore_level_start()
	resume()


func _on_new_game_pressed() -> void:
	if has_node("/root/GameState"):
		get_node("/root/GameState").new_game()
		resume()
	get_tree().change_scene_to_file("res://Scenes/Levels/level_00.tscn")
	

func _on_quit_pressed() -> void:
	resume()
	get_tree().change_scene_to_file("res://Scenes/UI/Menu/Start_screen.tscn")

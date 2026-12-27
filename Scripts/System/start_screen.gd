extends CanvasLayer
@onready var hover_sound: AudioStreamPlayer = $"hover sound"
@onready var buttons: Array[BaseButton] = [$VBoxContainer/Start, $VBoxContainer/Options, $VBoxContainer/Quit]
@onready var game_start: AudioStreamPlayer = $game_start


func _ready() -> void:
	for button in buttons:
		button.mouse_entered.connect(_play_hover)   
		button.focus_entered.connect(_play_hover)   

func _on_start_pressed() -> void: 
	game_start.play()
	GameState.new_game()
	get_tree().change_scene_to_file("res://Scenes/Levels/level_00.tscn")

func _on_options_pressed() -> void:
	pass

func _on_quit_pressed() -> void:
	get_tree().quit() 

func _play_hover() -> void:
	hover_sound.play()

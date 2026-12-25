extends Node2D
@onready var game_start: AudioStreamPlayer2D = $"game start"


func _ready() -> void:
	pass 

func _on_start_pressed() -> void:
	game_start.play()
	GameState.new_game()
	get_tree().change_scene_to_file("res://Scenes/Levels/level_00.tscn")

func _on_options_pressed() -> void:
	pass

func _on_quit_pressed() -> void:
	get_tree().quit() 

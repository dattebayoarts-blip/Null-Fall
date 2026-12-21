extends Node2D

func _ready() -> void:
	pass 

func _on_start_game_pressed() -> void:
	GameState.new_game()
	get_tree().change_scene_to_file("res://Scenes/Levels/Level00.tscn")

func _on_continue_game_pressed() -> void:
	pass

func _on_options_pressed() -> void:
	pass

func _on_quit_pressed() -> void:
	get_tree().quit() 

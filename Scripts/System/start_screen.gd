extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.

func _on_start_game_pressed() -> void:
	GameState.new_game()
	get_tree().change_scene_to_file("res://Scenes/Levels/Level00.tscn")

func _on_continue_game_pressed() -> void:
	pass

func _on_options_pressed() -> void:
	pass

func _on_quit_pressed() -> void:
	get_tree().quit() 

extends Node2D

func _ready() -> void:
	pass 

func _on_resume_game_pressed():
	get_tree().paused = false
	
func _on_quit_game_pressed():
	get_tree().quit()
	

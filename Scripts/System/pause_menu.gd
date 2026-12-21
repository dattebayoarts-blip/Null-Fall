extends CanvasLayer

func _ready() -> void:
	pass 


func _on_resume_pressed() -> void:
	pass # Replace with function body.


func _on_new_game_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Levels/Level00.tscn")


func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/UI/Start_screen.tscn")

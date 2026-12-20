extends Area2D
@onready var player: CharacterBody2D = $"../player"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("portal anim")
	body_entered.connect(_on_body_entered)

@export_file("*.tscn") var next_level: String


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and next_level != "":
		# deferred, because you can't change scenes in the middle of a physics callback
		get_tree().change_scene_to_file.call_deferred(next_level)

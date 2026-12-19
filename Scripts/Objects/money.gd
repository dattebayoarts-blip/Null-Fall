extends Area2D

@export var value: int = 1

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	sprite.play("default")

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.add_point(value)
		queue_free()

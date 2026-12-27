extends StaticBody2D

@export var solid_frames: Array[int] = [0, 1, 7]

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var shape: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	anim.frame_changed.connect(_update_collision)
	anim.play("default")
	_update_collision()

func _update_collision() -> void:
	var solid := solid_frames.has(anim.frame)
	shape.set_deferred("disabled", not solid)

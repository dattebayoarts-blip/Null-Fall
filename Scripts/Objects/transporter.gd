extends StaticBody2D
@onready var anim = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play("default")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if constant_linear_velocity <= Vector2(0,0):
		anim.flip_h
		
		

extends StaticBody2D

@export var open_time := 1.667
@export var close_time := 2.667
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var shape: CollisionShape2D = $CollisionShape2D
 
func _ready():
	anim.play("default")
	while true:
		await wait(open_time)
		_active(false)
		await wait(close_time)
		_active(true)

func wait(seconds: float):
	await get_tree().create_timer(seconds, false).timeout

func _active(active: bool):
	$CollisionShape2D.disabled = active
	shape.set_deferred("disabled", not active)

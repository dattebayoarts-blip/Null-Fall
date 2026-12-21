extends StaticBody2D

@export var visible_time := 1.0
@export var hidden_time := 1.0
@export var start_delay := 0.0

@onready var shape: CollisionShape2D = $CollisionShape2D

func _ready():
	await wait(start_delay)
	while true:
		await wait(visible_time)
		set_active(false)
		await wait(hidden_time)
		set_active(true)

func wait(seconds: float):
	await get_tree().create_timer(seconds, false).timeout

func set_active(active: bool):
	visible = active
	shape.set_deferred("disabled", not active)

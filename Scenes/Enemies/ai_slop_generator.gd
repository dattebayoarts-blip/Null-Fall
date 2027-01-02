extends StaticBody2D

@onready var slop_canon: Sprite2D = $"slop canon"
@onready var slop_canon_collision: CollisionShape2D = $"slopcanon collision"
@onready var slop_generator: Sprite2D = $"slop generator"
@onready var slop_generator_collision: CollisionPolygon2D = $slop_generator_collision




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	slop_canon.look_at(get_global_mouse_position())
	
	rotation_degrees = wrap(rotation_degrees, 0,360)
	
d	var bullet_instance = BULLET.instantiate()
	get_tree().root.add_child(bullet_instance)
	bullet_instance.global_position = muzzle.global_position
	bullet_instance.rotation = rotation
	
	

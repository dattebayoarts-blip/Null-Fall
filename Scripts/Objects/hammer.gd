extends StaticBody2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_1: CollisionPolygon2D = $CollisionPolygon2D
@onready var collision_2: CollisionPolygon2D = $CollisionPolygon2D2
@onready var collision_3: CollisionPolygon2D = $CollisionPolygon2D3
@onready var collision_4: CollisionPolygon2D = $CollisionPolygon2D4

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play("default")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if anim.sprite_frames:
		collision_1.disabled
		

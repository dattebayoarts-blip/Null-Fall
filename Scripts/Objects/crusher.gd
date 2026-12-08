extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hurt_area: Area2D = $Hurtbox
@onready var hurt_shape: CollisionShape2D = $Hurtbox/CollisionShape2D

const HEAD_X := 2.0           
const HEAD_W := 28.0
const HEAD := {
	0: [10, 31],
	1: [32, 53],
	2: [43, 63],
	3: [41, 62],
	4: [42, 63],
	5: [32, 53],
	6: [22, 43],
	7: [12, 33],
}
const HURT_FRAMES := [1, 2, 3, 4, 5]   

func _ready() -> void:
	hurt_shape.shape = RectangleShape2D.new()
	sprite.centered = false
	sprite.frame_changed.connect(_update)
	sprite.play()
	_update()

func _update() -> void:
	var f := sprite.frame
	var top: float = HEAD[f][0]
	var bottom: float = HEAD[f][1]
	var h := bottom - top
	hurt_shape.shape.size = Vector2(HEAD_W, h)
	hurt_shape.position = Vector2(HEAD_X + HEAD_W * 0.5, top + h * 0.5)
	hurt_shape.set_deferred("disabled", not (f in HURT_FRAMES))

func _physics_process(_d: float) -> void:
	if hurt_shape.disabled:
		return
	for b in hurt_area.get_overlapping_bodies():
		if b.has_method("hurt"):
			b.hurt(1, global_position.x + 16.0)

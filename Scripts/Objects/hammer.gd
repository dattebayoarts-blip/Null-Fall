extends StaticBody2D

const TOP_LEFT := Vector2(-16,-32)
const HEAD_X := 2.0
const HEAD_W := 28.0

const HEAD :={
	0: [10, 31], 1: [32, 53], 2: [43, 63], 3: [41, 62],
	4: [42, 63], 5: [32, 53], 6: [22, 43], 7: [12, 33],
}

const HURT_FRAME := [1,2,3,4,5]
const HIT_DAMAGE := 1

@onready var animation : AnimatedSprite2D = $AnimatedSprite2D
@onready var hurtbox: Area2D = $Hurtbox
@onready var collision_shape : CollisionShape2D = $Hurtbox/CollisionShape2D

func _ready() -> void:
	collision_shape.shape = RectangleShape2D.new()
	animation.frame_changed.connect(_update_hurtbox)
	animation.play("default")
	_update_hurtbox()
	
	
func _update_hurtbox() -> void:
	var f := animation.frame
	var top : float = HEAD[f][0]
	var h : float = HEAD[f][1] - top
	(collision_shape.shape as RectangleShape2D).size = Vector2(HEAD_W, h)
	collision_shape.position  = TOP_LEFT + Vector2(HEAD_X + HEAD_W * 0.5, top + h * 0.5)
	collision_shape.set_deferred("disabled" , not HURT_FRAME.has(f))
	
	
func _physics_process(_delta: float) -> void:
	
	if collision_shape.disabled:
		return
		
	for body in hurtbox.get_overlapping_bodies():
		if body.has_method("hurt"):
			body.hurt(HIT_DAMAGE, global_position.x)
			

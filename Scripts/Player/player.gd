extends CharacterBody2D

# Health/Lifes
var Lifes = 5

# Movement
@export var SPEED := 300.0
@export_range(0, 1) var acceleration := 0.1   # how quickly we reach full speed
@export_range(0, 1) var deceleration := 0.1   # how quickly we stop when no input

# Jumping
@export var JUMP_VELOCITY := -600.0
@export var Wall_Jump_Velocity := -500.0
@export_range(0, 1) var deaceleration_at_jump_release := 0.5

# Animation names 
@export_group("Animations")
@export var anim_idle := "Idle"
@export var anim_run := "Runing"
@export var anim_jump := "jump"
@export var anim_wall_jump := "Walljump"   

# WallJump
var is_wall_jumping := false  

# Attaching AnimationSprite2d to the Script
@onready var animation: AnimatedSprite2D = $"Player animation"


func _ready() -> void:
	animation.play("Idle")


# Main movement 
func _physics_process(delta: float) -> void:
	
	_apply_gravity(delta)
	_handle_jump()

	var direction := Input.get_axis("ui_left", "ui_right")
	_handle_horizontal_movement(direction)

	move_and_slide()
	_update_animation(direction)


# Gravity
func _apply_gravity(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta


func _handle_jump() -> void:
	
	# Jump and WallJump Code.
	if Input.is_action_just_pressed("ui_accept"):
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
		elif is_on_wall():
			# Jump up and push away from the wall.
			velocity.y = Wall_Jump_Velocity
			velocity.x = get_wall_normal().x * SPEED
			is_wall_jumping = true

	#variable jump height.
	if Input.is_action_just_released("ui_accept") and velocity.y < 0:
		velocity.y *= deaceleration_at_jump_release


# acceleration and deacceleration.
func _handle_horizontal_movement(direction: float) -> void:
	
	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, SPEED * acceleration)
		animation.flip_h = direction < 0  # face the direction we're moving
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * deceleration)


func _update_animation(direction: float) -> void:
	
	if is_on_floor() or velocity.y >= 0:
		is_wall_jumping = false

	if not is_on_floor():
		
		if is_wall_jumping:
			_play(anim_wall_jump)   # wall jump
		elif velocity.y < 0:
			_play(anim_jump)        # jump
		else:
			_play(anim_jump)        # falling (no separate fall animation)
	
	elif direction:
		_play(anim_run)
	else:
		_play(anim_idle)


# Only play existing Animation (To prevent errors while testing.).
func _play(anim_name: String) -> void:
	
	if animation.sprite_frames.has_animation(anim_name):
		animation.play(anim_name)
	elif animation.sprite_frames.has_animation(anim_idle):
		animation.play(anim_idle)
		
		
#Death Mechanism
func _player_died():
	Lifes -= 1 
	if Lifes <= 0:
		get_tree().reload_current_scene()
	

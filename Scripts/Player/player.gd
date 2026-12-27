extends CharacterBody2D
signal died

# Death
const DEATH_SCREEN_SCENE := preload("res://Scenes/UI/Menu/death_screen.tscn")
var death_screen: CanvasLayer
var is_dead := false

#Health
@export var max_health = 100
@onready var current_health: int = max_health

# Movement
@export var SPEED := 250.0
@export_range(0, 1) var acceleration := 0.1
@export_range(0, 1) var deceleration := 0.1


# Jumping
@export var JUMP_VELOCITY := -400.0
@export var Wall_Jump_Velocity := -400.0
@export_range(0, 1) var deaceleration_at_jump_release := 0.5


# Animation names
@export_group("Animations")
@export var anim_idle := "Idle"
@export var anim_run := "Runing"
@export var anim_jump := "jump"
@export var anim_wall_jump := "Walljump"
@export var anim_dash := "dash"          # falls back to Idle if it doesn't exist
@export var anim_death := "death"
@export var anim_money := "default"


# WallJump
var is_wall_jumping := false

# Dash
@export_group("Dash")
@export var dash_speed := 1000.0
@export var dash_max_distance := 300.0
@export var dash_curve: Curve
@export var dash_cooldown := 1.0
@export var allow_air_dash := true
var is_dashing := false
var dash_start_position := 0.0
var dash_direction := 0
var dash_timer := 0.0
var dash_elapsed := 0.0
var air_dash_used := false

@onready var animation: AnimatedSprite2D = $"Player animation"
@onready var Money_Lable: Label = $CanvasLayer/Label

func _ready() -> void:
	add_to_group("player")
	death_screen = get_node_or_null("Death_Screen")
	
	if death_screen == null:
		death_screen = DEATH_SCREEN_SCENE.instantiate()
		add_child(death_screen)
	
	_play(anim_idle)
	_play(anim_money)
	_update_money_label()
	GameState.start_level()
	
	
func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")

	# Dash bookkeeping
	if is_on_floor():
		air_dash_used = false
	
	if dash_timer > 0:
		dash_timer -= delta

	_dash_input(direction)

	if is_dashing:
		_dash(delta)
	else:
		_apply_gravity(delta)
		_handle_jump()
		_handle_horizontal_movement(direction)

	move_and_slide()
	_update_animation(direction)
	die()
	
	#Death
	if is_dead:
		return


# Dash 
func _dash_input(direction: float) -> void:
	
	if not Input.is_action_just_pressed("dash"):
		return
	
	if is_dashing or dash_timer > 0:
		return
	
	if not is_on_floor():
		if not allow_air_dash or air_dash_used:
			return
		air_dash_used = true

	is_dashing = true
	dash_start_position = position.x
	dash_elapsed = 0.0
	dash_timer = dash_cooldown
	# Dash the way you're facing
	
	if direction != 0:
		dash_direction = sign(direction)
	else:
		dash_direction = -1 if animation.flip_h else 1
	animation.flip_h = dash_direction < 0


func _dash(delta: float) -> void:
	dash_elapsed += delta
	var current_distance: float = abs(position.x - dash_start_position)

	if current_distance >= dash_max_distance or is_on_wall() or dash_elapsed > 0.6:
		is_dashing = false
		velocity.x = dash_direction * SPEED   # don't keep sliding at dash speed
		return

	var curve_factor := 1.0
	if dash_curve:
		curve_factor = dash_curve.sample(current_distance / dash_max_distance)
	velocity.x = dash_direction * dash_speed * curve_factor
	velocity.y = 0   # no gravity while dashing


# Normal movement 
func _apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

# Jump
func _handle_jump() -> void:
	if Input.is_action_just_pressed("ui_accept"):
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
		elif is_on_wall():
			velocity.y = Wall_Jump_Velocity
			velocity.x = get_wall_normal().x * SPEED
			is_wall_jumping = true

	if Input.is_action_just_released("ui_accept") and velocity.y < 0:
		velocity.y *= deaceleration_at_jump_release


func _handle_horizontal_movement(direction: float) -> void:
	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, SPEED * acceleration)
		animation.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * deceleration)


# Animation

func _update_animation(direction: float) -> void:
	if is_on_floor() or velocity.y >= 0:
		is_wall_jumping = false

	if is_dashing:
		_play(anim_dash)
	elif not is_on_floor():
		if is_wall_jumping:
			_play(anim_wall_jump)
		else:
			_play(anim_jump)
	elif direction:
		_play(anim_run)
	else:
		_play(anim_idle)


func _play(anim_name: String) -> void:
	if animation.sprite_frames.has_animation(anim_name):
		animation.play(anim_name)
	elif animation.sprite_frames.has_animation(anim_idle):
		animation.play(anim_idle)

			
#Death
func die() -> void:
	if is_dead:
		return
	if global_position.y >= 800:  
		kill()

func kill() -> void:
	is_dead = true
	velocity = Vector2.ZERO
	_play(anim_death)
	died.emit()
	await get_tree().create_timer(0.8).timeout  # let the death animation play

	death_screen.show_screen()

# Collectables	
func add_point(amount: int = 3) -> void:
	GameState.money += amount
	_update_money_label()
	$"collected music".play()

func _update_money_label() -> void:
	Money_Lable.text = ": %d" % GameState.money
	
# Pause menu
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Pause"):
		get_tree().paused = true
		get_tree().change_scene_to_file("res://Scenes/UI/Pause menu.tscn")	

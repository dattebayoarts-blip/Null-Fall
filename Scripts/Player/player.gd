extends CharacterBody2D

signal died

# Death
const DEATH_SCREEN_SCENE := preload("res://Scenes/UI/Menu/death_screen.tscn")
@export var fall_limit := 800.0        # below this Y the player dies
var death_screen: CanvasLayer
var is_dead := false

# Damage
@export var safe_fall_height := 250.0
@export var fall_damage_step := 50.0
var _falling := false
var _fall_start_y := 0.0

# Knockback
var _knockback_timer := 0.0


# Health 
@export var max_health := 100
var current_health := 0
const HURT_COOLDOWN := 1
var _hurt_timer := 0
@onready var health_bar: ProgressBar = $HealthBar


# Movement
@export_group("Movement")
@export var speed := 250.0
@export_range(0.0, 1.0) var acceleration := 0.1
@export_range(0.0, 1.0) var deceleration := 0.1

# Jump
@export_group("Jumping")
@export var jump_velocity := -400.0
@export var wall_jump_velocity := -400.0
@export_range(0.0, 1.0) var jump_release_damping := 0.5

# Dash
@export_group("Dash")
@export var dash_speed := 1000.0
@export var dash_max_distance := 300.0
@export var dash_curve: Curve
@export var dash_cooldown := 1.0
@export var allow_air_dash := true
@export var dash_max_time := 0.6

# Animation names
@export_group("Animations")
@export var anim_idle := "Idle"
@export var anim_run := "Runing"
@export var anim_jump := "jump"
@export var anim_wall_jump := "Walljump"
@export var anim_dash := "dash"       
@export var anim_death := "death"

# Runtime state
var is_wall_jumping := false
var is_dashing := false
var dash_start_x := 0.0
var dash_direction := 1.0
var dash_timer := 0.0
var dash_elapsed := 0.0
var air_dash_used := false
var _was_running := false  

# Nodes
@onready var animation: AnimatedSprite2D = $"Player animation"
@onready var money_label: Label = $"Money lable/Label"
@onready var running_sound: AudioStreamPlayer2D = $"Running sound"
@onready var jump_sound: AudioStreamPlayer2D = $"Jump sound"
@onready var dash_sound: AudioStreamPlayer2D = $"Dash sound" 
@onready var collected_music: AudioStreamPlayer2D = $"collected music"

func _ready() -> void:
	$"Money lable/AnimatedSprite2D".play("default")
	add_to_group("player")
	death_screen = _find_death_screen()
	current_health = max_health
	health_bar.init_health(max_health)
	_play(anim_idle)
	_update_money_label()
	GameState.start_level()


func _physics_process(delta: float) -> void:
	# A dead player does nothing until the death screen takes over.
	if is_dead:
		return
	
	if _hurt_timer 	> 0.0:
		_hurt_timer -= delta

	if global_position.y >= fall_limit:
		kill()
		return

	var direction := Input.get_axis("ui_left", "ui_right")

	if is_on_floor():
		air_dash_used = false
	
	if dash_timer > 0.0:
		dash_timer -= delta

	_dash_input(direction)

	if is_dashing:
		_dash(delta)
	
	else:
		_apply_gravity(delta)
		_handle_jump()
		
		if _knockback_timer > 0.0:
			_knockback_timer -= delta
		else:
			_handle_horizontal_movement(direction)
	
	var  was_on_floor:= is_on_floor()
	_check_landing(was_on_floor)
	move_and_slide()
	_update_animation(direction)


# Damage
func hurt(amount: int, _from: float) -> void:
	if is_dead or _hurt_timer > 0.0:
		return
	
	_hurt_timer = HURT_COOLDOWN
	current_health = maxi(current_health - amount, 0)
	health_bar.health = current_health
	animation.play("hurt")
	
	if current_health <= 0:
		kill()
		return
		
	if not is_dead:
		_knockback_timer = 0.2
		is_dashing = false
		var push := -1.0 if global_position.x < _from else 1.0
		velocity = Vector2(push * 300.0, -200.0)
		

# Fall Damage
func _check_landing(_was_on_floor: bool) -> void:
	
	if not is_on_floor() and velocity.y > 0.0 and not _falling:
		_falling = true
		_fall_start_y = global_position.y
	
	elif is_on_floor() and _falling:
		_falling = false
		var height := global_position.y - _fall_start_y
		
		if height > safe_fall_height:
			var damage := ceili((height - safe_fall_height) / fall_damage_step)
			hurt(damage, global_position.x)
	
	
# Death
func kill() -> void:
	
	if is_dead:
		return
	
	is_dead = true
	running_sound.stop()
	jump_sound.stop()
	velocity = Vector2.ZERO
	_play(anim_death)
	died.emit()
	await get_tree().create_timer(0.8).timeout   # lets the death animation play
	
	if death_screen:
		death_screen.show_screen()


# Death screen Finder
func _find_death_screen() -> CanvasLayer:
	
	for child in get_children():
		
		if child is CanvasLayer and child.has_method("show_screen"):
			return child
	
	var screen: CanvasLayer = DEATH_SCREEN_SCENE.instantiate()
	add_child(screen)
	return screen


# Dash

func _dash_input(direction: float) -> void:
	
	if not Input.is_action_just_pressed("dash"):
		return
	
	if is_dashing or dash_timer > 0.0:
		return
	
	if not is_on_floor():
		
		if not allow_air_dash or air_dash_used:
			return
		
		air_dash_used = true

	is_dashing = true
	dash_start_x = position.x
	dash_elapsed = 0.0
	dash_timer = dash_cooldown
	
	# Dash Sound
	dash_sound.play()
	
	# Dash the way you're facing.
	if direction != 0.0:
		dash_direction = signf(direction)
	
	else:
		dash_direction = -1.0 if animation.flip_h else 1.0
	animation.flip_h = dash_direction < 0.0


func _dash(delta: float) -> void:
	dash_elapsed += delta
	var distance := absf(position.x - dash_start_x)

	if distance >= dash_max_distance or is_on_wall() or dash_elapsed > dash_max_time:
		is_dashing = false
		velocity.x = dash_direction * speed   # stop sliding during dash
		return

	var curve_factor := 1.0
	
	if dash_curve:
		curve_factor = dash_curve.sample(distance / dash_max_distance)
	
	velocity.x = dash_direction * dash_speed * curve_factor
	velocity.y = 0.0                          # no gravity while dashing


# Normal Movment

func _apply_gravity(delta: float) -> void:
	
	if not is_on_floor():
		velocity += get_gravity() * delta


func _handle_jump() -> void:
	
	if Input.is_action_just_pressed("ui_accept"):
		
		if is_on_floor():
			velocity.y = jump_velocity
		
		elif is_on_wall():
			velocity.y = wall_jump_velocity
			velocity.x = get_wall_normal().x * speed
			is_wall_jumping = true

	# Variable height jump
	if Input.is_action_just_released("ui_accept") and velocity.y < 0.0:
		velocity.y *= jump_release_damping


func _handle_horizontal_movement(direction: float) -> void:
	
	if direction != 0.0:
		velocity.x = move_toward(velocity.x, direction * speed, speed * acceleration)
		animation.flip_h = direction < 0.0
	
	else:
		velocity.x = move_toward(velocity.x, 0.0, speed * deceleration)


# Animation and sound

func _update_animation(direction: float) -> void:
	
	if is_on_floor() or velocity.y >= 0.0:
		is_wall_jumping = false

	var running := is_on_floor() and not is_dashing and direction != 0.0

	
	if is_dashing:
		_play(anim_dash)
	
	elif not is_on_floor():
		_play(anim_wall_jump if is_wall_jumping else anim_jump)
		
		if not jump_sound.playing and velocity.y < 0.0:   # once per jump
			jump_sound.play()
	
	elif running:
		_play(anim_run)
	
	else:
		_play(anim_idle)

	# Running sound effect
	if running and not _was_running:
		running_sound.play()
		
	elif not running and _was_running:
		running_sound.stop()
	
	_was_running = running


func _play(anim_name: String) -> void:
	
	if animation.sprite_frames.has_animation(anim_name):
		animation.play(anim_name)
	
	elif animation.sprite_frames.has_animation(anim_idle):
		animation.play(anim_idle)


# Money
func add_point(amount: int = 3) -> void:
	GameState.money += amount
	_update_money_label()
	collected_music.play()


func _update_money_label() -> void:
	money_label.text = ": %d" % GameState.money

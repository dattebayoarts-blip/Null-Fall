extends Area2D

@export var min_money := 3
@export var max_money := 10

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hint: Label = $instruction
@onready var open_sound: AudioStreamPlayer2D = $"open sound"

var player_near: Node2D = null
var opened := false

func _ready() -> void:
	sprite.stop()
	sprite.frame = 0
	hint.visible = false
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.name == ("player") and not opened:
		player_near = body
		hint.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body == player_near:
		player_near = null
		hint.visible = false

func _process(_delta: float) -> void:
	if player_near and not opened and Input.is_action_just_pressed("Open chest"):
		open_sound.play()
		open_chest()

func open_chest() -> void:
	opened = true
	var amount := randi_range(min_money, max_money)
	player_near.add_point(amount)
	sprite.play("default")
	hint.text = "+%d" % amount
	hint.visible = true
	await get_tree().create_timer(3).timeout
	hint.visible = false

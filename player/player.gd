class_name Player extends CharacterBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite: Sprite2D = $Sprite2D
@onready var audio_stream_player: AudioStreamPlayer2D = $AudioStreamPlayer2D

enum STATE { IDLE, WALK }

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var current_animation := "idle"
var last_direction := 1.0
var state: STATE = STATE.IDLE

func _ready() -> void:
	GameManager.register_player(self)

func _physics_process(delta: float) -> void:
	handle_gravity(delta)
	handle_input(delta)
	handle_movement()
	handle_animations()

	move_and_slide()

func handle_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

func handle_input(delta: float) -> void:
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		last_direction = direction
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

func handle_movement() -> void:
	if velocity.length() == 0:
		state = STATE.IDLE
	else:
		state = STATE.WALK

func handle_animations() -> void:
	sprite.flip_h = last_direction == -1.0

	if state == STATE.WALK:
		animation_player.play("move")
	elif state == STATE.IDLE:
		animation_player.play("idle")

func play_hop_sound() -> void:
	audio_stream_player.pitch_scale = randf_range(.9, 1.1)
	audio_stream_player.play()

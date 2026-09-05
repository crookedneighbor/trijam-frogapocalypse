class_name Player extends CharacterBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite: Sprite2D = $Sprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var current_animation := "idle"
var last_direction := 1.0

func _ready() -> void:
	GameManager.register_player(self)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		last_direction = direction
		update_animation("move")
		velocity.x = direction * SPEED
	else:
		update_animation("idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func update_animation(anim_name: String) -> bool:
	sprite.flip_h = last_direction == -1.0
	if anim_name == current_animation:
		return false
	current_animation = anim_name
	animation_player.play(anim_name)
	return true

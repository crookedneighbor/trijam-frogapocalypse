class_name Grasshopper extends Bug

const SPEED := 50.0
const JUMPING_SPEED := 300.0
const JUMP_VELOCITY_MIN := -200.0
const JUMP_VELOCITY_MAX := -500.0

var can_move := false

func _ready() -> void:
	super()
	prepare_to_move()

func _physics_process(delta: float) -> void:	
	if not is_on_floor(): 
		velocity += get_gravity() * delta
		velocity.x = JUMPING_SPEED
	else:
		velocity.x = SPEED

	move_and_slide()


func prepare_to_move() -> void:
	can_move = false
		
	await get_tree().create_timer(randf_range(.1, 1.5)).timeout
	if is_on_floor():
		velocity.y = randi_range(JUMP_VELOCITY_MIN, JUMP_VELOCITY_MAX)
	prepare_to_move()
	can_move = true
	

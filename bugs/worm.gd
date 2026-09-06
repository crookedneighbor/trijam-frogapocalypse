class_name Worm extends Bug

@onready var sprite: Sprite2D = $BugSprite

var speed: float

func _ready() -> void:
	super()
	speed = randf_range(0.1, 0.5)

func _physics_process(delta: float) -> void:	
	if sprite.frame == 45:
		velocity.x = move_toward(velocity.x, velocity.x + 1, delta * speed)
	
	move_and_slide()

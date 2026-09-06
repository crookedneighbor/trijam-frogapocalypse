class_name Firefly extends Bug

var speed: float

func _ready() -> void:
	super()
	speed = randf_range(12000, 1500)

func _physics_process(delta: float) -> void:	
	velocity.x = speed * delta
	
	move_and_slide()

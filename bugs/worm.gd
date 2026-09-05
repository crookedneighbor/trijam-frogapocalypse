class_name Worm extends Bug

var speed: float

func _ready() -> void:
	super()
	speed = randf_range(0.1, 0.5)

func _physics_process(delta: float) -> void:
	super(delta)
	
	if sprite.frame == 45:
		velocity.x = move_toward(velocity.x, velocity.x + 1, delta * speed)
	
	move_and_slide()


func _on_body_entered(body: Node2D) -> void:
	pass # Replace with function body.

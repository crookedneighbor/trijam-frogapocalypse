class_name Dragonfly extends Bug

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var speed: float

func _ready() -> void:
	super()
	speed = randf_range(12000, 1500)
	var color_index := randi_range(1, 3)
	animation_player.play("fly_" + str(color_index))
	

func _physics_process(delta: float) -> void:	
	velocity.x = speed * delta
	
	move_and_slide()

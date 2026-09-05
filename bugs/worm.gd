class_name Worm extends Bug

func _physics_process(delta: float) -> void:
	super(delta)
	
	if sprite.frame == 45:
		velocity.x = move_toward(velocity.x, velocity.x + 1, delta)
	
	move_and_slide()


func _on_area_player_entered(body: Node2D) -> void:
	consume()

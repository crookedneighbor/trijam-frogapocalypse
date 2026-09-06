extends Area2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	body.visible = false
	body.process_mode = Node.PROCESS_MODE_DISABLED
	get_tree().paused = true
	animation_player.play("fly_away")
	var tween = create_tween()
	tween.tween_property(self, "global_position:y", -400, 4).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	
	await tween.finished
	
	get_tree().paused = false
	GameManager.win()

extends Node2D

func _on_bug_killer_body_entered(body: Node2D) -> void:
	# kill any bugs that move past the end
	body.queue_free()

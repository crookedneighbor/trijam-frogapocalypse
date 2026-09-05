class_name BugEatenArea extends Area2D

signal eaten

func _on_body_entered(body: Node2D) -> void:
	if body is not Player:
		return
	eaten.emit()

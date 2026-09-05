@tool
class_name Bug extends CharacterBody2D

@export var kind: String

@onready var sprite: Sprite2D = $BugSprite

signal was_eaten

func _physics_process(delta: float) -> void:
	# Add the gravity.
	# TODO probably get rid of for beat em up style
	if not is_on_floor():
		velocity += get_gravity() * delta

func consume() -> void:
	was_eaten.emit(self)
	queue_free()

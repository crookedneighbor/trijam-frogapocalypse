class_name Bug extends CharacterBody2D

@export var kind: String

@onready var sprite: Sprite2D = $BugSprite

var eaten_area: BugEatenArea

signal was_eaten

func _ready() -> void:
	for c in get_children():
		if c is BugEatenArea:
			eaten_area = c

	if eaten_area:
		eaten_area.eaten.connect(consume)
	
	GameManager.register_bug(self)

func consume() -> void:
	eaten_area.eaten.disconnect(consume)
	was_eaten.emit(self)
	queue_free()

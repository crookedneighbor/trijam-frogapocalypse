class_name Bug extends CharacterBody2D

@export var kind: String

@onready var audio_stream_player: AudioStreamPlayer2D = $AudioStreamPlayer2D

var eaten_area: BugEatenArea
@export var vertical_offset = 0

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
	
	audio_stream_player.pitch_scale = randf_range(.8, 1.2)
	audio_stream_player.play()
	
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0, 0.1)
	await audio_stream_player.finished
	
	queue_free()

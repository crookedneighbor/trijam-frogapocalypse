extends CanvasLayer

@onready var audio_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var explantory_text: RichTextLabel = $"Explantory Text"

var ready_to_play := false

func _ready() -> void:
	if GameManager.end_state == "fail":
		explantory_text.text = """The frog ate
many bugs
but was left stranded on the dead planet"""
	elif GameManager.end_state == "win":
		explantory_text.text = """The frog ate
many bugs
and found many more on their new home in the stars"""

func _unhandled_input(event: InputEvent) -> void:
	if event.is_pressed():
		get_tree().change_scene_to_file("res://level/game.tscn")

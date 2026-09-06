extends CanvasLayer

@onready var audio_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var explantory_text: RichTextLabel = $"Explantory Text"

var ready_to_play := false

func _ready() -> void:
	if GameManager.end_state == "fail":
		explantory_text.text = "The game is over. You died with the world."
	elif GameManager.end_state == "win":
		explantory_text.text = "The game is over. You survived!"

	await get_tree().create_timer(1).timeout
	ready_to_play = true

func _unhandled_input(event: InputEvent) -> void:
	if not ready_to_play:
		return
	
	if event.is_pressed():
		ready_to_play = false
		var tween = create_tween()
		tween.tween_property(audio_player, "volume_db", -40.0, 3).set_trans(Tween.TRANS_SINE)
		await tween.finished
		get_tree().change_scene_to_file("res://level/game.tscn")

extends CanvasLayer

@onready var audio_player: AudioStreamPlayer = $AudioStreamPlayer

var ready_to_play := false

func _ready() -> void:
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

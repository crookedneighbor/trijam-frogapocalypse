extends CanvasLayer

var ready_to_play := false

func _ready() -> void:
	await get_tree().create_timer(1).timeout
	ready_to_play = true

func _unhandled_input(event: InputEvent) -> void:
	if not ready_to_play:
		return
	
	if event.is_pressed():
		get_tree().change_scene_to_file("res://level/game.tscn")

extends CanvasLayer

@onready var explantory_text: RichTextLabel = $"Explantory Text"
@onready var press_any: RichTextLabel = $"Press Any"
@onready var title: RichTextLabel = $Title

var state = "intro"

func _unhandled_input(event: InputEvent) -> void:
	if not event.is_pressed():
		return

	if state == "intro":
		state = "title"
		explantory_text.visible = false
		title.visible = true
		press_any.visible = true
		return

	if state == "title":
		get_tree().change_scene_to_file("res://level/game.tscn")

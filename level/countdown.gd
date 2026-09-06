extends CanvasLayer

@onready var timer: Timer = $Timer
@onready var label: RichTextLabel = $Label

func _process(_delta: float) -> void:
	var time_left: float = $Timer.time_left
	var minutes: int = floori(time_left / 60.0)
	var seconds: int = int(time_left) % 60
	label.text = "%2d:%02d" % [minutes, seconds]

func _on_timeout() -> void:
	GameManager.game_over()

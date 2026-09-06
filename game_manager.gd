class_name GameManger extends Node

var player: Player

func register_player(_player: Player) -> void:
	player = _player

func register_bug(_bug: Bug) -> void:
	if not player:
		return
	
	_bug.global_position.y = randi_range(50, 100)
	_bug.global_position.x = player.global_position.x + get_viewport().content_scale_size.x + 10

func game_over() -> void:
	get_tree().change_scene_to_file("res://level/ending.tscn")

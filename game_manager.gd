class_name GameManger extends Node

var player: Player

var end_state: String = "fail"

func register_player(_player: Player) -> void:
	player = _player

func register_bug(_bug: Bug) -> void:
	if not player:
		return
	
	_bug.global_position.y = randi_range(50, 100) + _bug.vertical_offset
	_bug.global_position.x = player.global_position.x + get_viewport().content_scale_size.x + 10

func game_over() -> void:
	end_state = "fail"
	get_tree().change_scene_to_file("res://level/ending.tscn")

func win() -> void:
	end_state = "win"
	get_tree().change_scene_to_file("res://level/ending.tscn")

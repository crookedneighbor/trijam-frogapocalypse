class_name BugSpawner extends Node2D

const WORM = preload("uid://bpmlil3qivp1r")

const MAX_BUGS_ON_SCREEN = 10

var spawning := false

func _process(_delta: float) -> void:
	if spawning or get_children().size() > MAX_BUGS_ON_SCREEN:
		return

	spawning = true
	await get_tree().create_timer(randf_range(1, 3)).timeout

	var worm := WORM.instantiate()
	add_child(worm)
	spawning = false

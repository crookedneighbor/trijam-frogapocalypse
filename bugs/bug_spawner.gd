class_name BugSpawner extends Node2D

const WORM = preload("uid://bpmlil3qivp1r")
const GRASSHOPPER = preload("uid://ckmem5e47jrql")
const LADYBUG = preload("uid://cqgmd0ckm0ree")
const DRAGONFLY = preload("uid://cdom6ufsvqot")
const FIREFLY = preload("uid://jblv6q25w5sr")

var BUGS = []

const MAX_BUGS_ON_SCREEN = 1

var spawning := false

func _ready() -> void:
	BUGS.append(WORM)
	BUGS.append(WORM)
	BUGS.append(GRASSHOPPER)
	BUGS.append(GRASSHOPPER)
	BUGS.append(LADYBUG)
	BUGS.append(LADYBUG)
	BUGS.append(DRAGONFLY)
	BUGS.append(DRAGONFLY)
	BUGS.append(DRAGONFLY)
	BUGS.append(DRAGONFLY)
	BUGS.append(DRAGONFLY)
	BUGS.append(FIREFLY)

func _process(_delta: float) -> void:
	if spawning or get_children().size() > MAX_BUGS_ON_SCREEN:
		return

	spawning = true
	await get_tree().create_timer(randf_range(1, 3)).timeout

	# TODO how to type this
	var SomeBug = BUGS.pick_random()
	add_child(SomeBug.instantiate())
	spawning = false

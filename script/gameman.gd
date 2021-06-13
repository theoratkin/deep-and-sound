extends Node2D


onready var background = get_node("background")
onready var player = get_node("player")
onready var train = get_node("train")
onready var camera = get_node("train/camera")
onready var enemies = get_node("enemies")


var level_end = false


func _ready():
	enemies.start()


func _process(_delta):
	if train.position.x + train.train_center >= background.end_x and not level_end:
		level_end = true
		on_level_end()


func on_level_end():
	# Unparenting camera
	var pos = camera.global_position
	train.remove_child(camera)
	add_child(camera)
	camera.global_position = pos
	# Locking player
	player.can_move = false
	# Locking train
	train.moving = true
	# Stopping monsters
	enemies.stop()

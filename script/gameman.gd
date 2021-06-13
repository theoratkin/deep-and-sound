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


func set_camera_parent(parent):
	var pos = camera.global_position
	camera.get_node("..").remove_child(camera)
	parent.add_child(camera)
	camera.global_position = pos

func on_level_end():
	# Unparenting camera
	set_camera_parent(self)
	# Locking player
	player.can_move = false
	# Locking train
	train.moving = true
	# Stopping monsters
	enemies.stop()

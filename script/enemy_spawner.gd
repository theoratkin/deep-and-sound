extends Node2D


const MIN_DISTANCE_FROM_CENTER = 400


var enemies_count = 5


onready var camera = get_node("/root/world/train/camera")
onready var zombie_prefab = load("res://prefab/zombie.tscn")
onready var train = get_node("/root/world/train")

func _ready():
	randomize()


func spawn():
	if get_child_count() - 1 == enemies_count:
		return
	var min_pos = train.global_position.x + train.train_center - MIN_DISTANCE_FROM_CENTER
	var max_pos = train.global_position.x + train.train_center + MIN_DISTANCE_FROM_CENTER
	var zombie = zombie_prefab.instance()
	add_child(zombie)
	zombie.position.y = 103
	var left = randi() % 2 == 0
	zombie.position.x = min_pos if left else max_pos
	if left:
		print("Spawned 1 zombie on the left")
	else:
		print("Spawned 1 zombie on the right")


func _on_timer_timeout():
	spawn()

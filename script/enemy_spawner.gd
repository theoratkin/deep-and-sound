extends Node2D


const MIN_DISTANCE_FROM_CENTER = 200


var max_enemies = 5


onready var camera = get_node("/root/world/train/camera")
onready var zombie_prefab = load("res://prefab/zombie.tscn")
onready var train = get_node("/root/world/train")

func _ready():
	randomize()
	pass


func spawn():
	if get_child_count() - 1 == max_enemies:
		return
	print("Spawned 1 zombie")
	var min_pos = train.global_position.x + train.train_center - MIN_DISTANCE_FROM_CENTER
	var max_pos = train.global_position.x + train.train_center + MIN_DISTANCE_FROM_CENTER
	var zombie = zombie_prefab.instance()
	add_child(zombie)
	zombie.position.y = 103
	zombie.position.x = min_pos if randi() % 2 == 0 else max_pos
	zombie.position.x += sign(zombie.position.x) * 100


func _on_timer_timeout():
	spawn()

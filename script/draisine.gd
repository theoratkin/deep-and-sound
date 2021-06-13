extends KinematicBody2D

export var flip_direction = false

const ACCELERATION_RATE = 15
const DECELERATION_RATE = 7

var train
var player_inside = false
var moving = false
var direction = Vector2.RIGHT

var speed = 0
var hit_speed = 15


# Called when the node enters the scene tree for the first time.
func _ready():
	if flip_direction:
		direction = -direction;
	train = get_node("..")


func _physics_process(delta):
	if moving:
		speed += ACCELERATION_RATE * delta
	elif speed > 0:
		speed -= DECELERATION_RATE * delta
	elif speed < 0:
		speed = 0
	if speed > hit_speed:
		$area.collision_layer = 0b00000000000000000011
	else:
		$area.collision_layer = 0b00000000000000000001
	train.position = train.position.move_toward(train.position + direction, delta * speed)


func drive(state):
	if state: $sprite.play("default")
	else: $sprite.stop()
	moving = state


func _on_area_body_entered(body):
	if body.is_in_group("player"):
		player_inside = true
		body.draisine = self
	if body.is_in_group("enemy"):
		body.ram(global_position)


func _on_area_body_exited(body):
	if body.is_in_group("player"):
		player_inside = false
		body.draisine = null
		drive(false)

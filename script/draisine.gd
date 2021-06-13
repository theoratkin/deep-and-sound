extends KinematicBody2D

export var flip_direction = false

const ACCELERATION_RATE = 15
const DECELERATION_RATE = 7

var train
var player_inside = false
var moving = false
var direction = Vector2.RIGHT

var speed = 0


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
	train.position = train.position.move_toward(train.position + direction, delta * speed)


func drive(state):
	if state: $sprite.play("default")
	else: $sprite.stop()
	moving = state


func _on_area_body_entered(body):
	player_inside = true
	body.draisine = self


func _on_area_body_exited(body):
	player_inside = false
	body.draisine = null
	drive(false)

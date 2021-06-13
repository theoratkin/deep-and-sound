extends KinematicBody2D

signal on_jump

var can_move = true

var snap = false

var run_speed = 50
var jump_speed = -140
var gravity = 400

var velocity = Vector2()

var startx

var sprite
var eyelids

var idle_name = "idle"

var draisine = null

const JUMP_BUFFER = 0.3
var _jump_buffer = 0.0

onready var column = get_node("/root/world/column_tracker")
onready var background = get_node("/root/world/background")

var ore_pos

func _ready():
	sprite = $sprite
	eyelids = get_node("eyelids")
	blink(true)
	align_position_to_pixels()
	startx = position.x
	#set_active(false)


func set_active(state):
	can_move = state
	visible = state


func blink(state):
	if !state:
		eyelids.stop()
		get_node("eyelid").visible = false
		get_node("eyelid2").visible = false
	else:
		eyelids.play("eyelids")


func align_position_to_pixels():
	position = Vector2(round(position.x), position.y)


func flip(state):
	transform.x = Vector2(-1 if state else 1, 0)


func get_input():
	if not can_move:
		velocity.x = 0
		#sprite.play(idle_name)
		blink(true)
		align_position_to_pixels()
		return
	velocity.x = 0
	var right = Input.is_action_pressed('right')
	var left = Input.is_action_pressed('left')
	#var jump = Input.is_action_just_pressed('jump')
	var jump = false
	
	if not is_on_floor() and jump:
		_jump_buffer = JUMP_BUFFER
	
	if is_on_floor() and (jump or _jump_buffer > 0):
		velocity.y = jump_speed
		_jump_buffer = 0
		emit_signal("on_jump")
	
	if right:
		if is_on_floor():
			sprite.play("run")
		#blink(false)
		flip(false)
		velocity.x += run_speed
	if left:
		if is_on_floor():
			sprite.play("run")
		#blink(false)
		flip(true)
		velocity.x -= run_speed
	if !right and !left:
		if is_on_floor() and sprite.animation != "mine":
			sprite.play("idle")
		blink(true)
		#flip(false)
		#align_position_to_pixels()
	
	if !is_on_floor():
		if !right and !left:
			sprite.play("jump")
		blink(false)
	if right or left:
		#blink(false)
		if !is_on_floor() and not "jump" in sprite.animation:
				sprite.play("jump")

	if draisine != null:
		if Input.is_action_pressed("drive"):
			draisine.drive(true)
			snap = true
		else:
			snap = false
			draisine.drive(false)
	
	if Input.is_action_just_pressed("mine"):
		if column.ore_pos != null:
			ore_pos = column.ore_pos
			sprite.play("mine")

func _physics_process(delta):
	velocity += get_floor_velocity()
	velocity.y += gravity * delta
	get_input()
	if not snap:
		velocity = move_and_slide(velocity, Vector2(0, -1))
	else:
		velocity = move_and_slide_with_snap(velocity, Vector2(0, 8), Vector2(0, -1))
	if _jump_buffer > 0:
		_jump_buffer -= delta


func _on_animation_finished():
	if sprite.animation == "mine":
		var colors = {
			"g" : Color("b37d11"),
			"r" : Color("971b1b"),
			"e" : Color("159b23"),
			"d" : Color("9fdfd5")
		}
		var lifetime = {
			2 : 1.3,  3 : 1.2, 4 : 1.15, 5 : 1.1,
			6 : 1.04, 7 : .95, 8 : .87,  9 : .78, 10 : .68, 11 : .55
		}
		var type = background.mine_ore(ore_pos)
		column.update()
		sprite.play("idle")
		var particle = get_node("/root/world/ore_particle")
		particle.emitting = true
		particle.position = ore_pos * 8 + Vector2(4, 4)
		particle.color = colors[type]
		particle.lifetime = lifetime[int(ore_pos.y)]
		particle.restart()

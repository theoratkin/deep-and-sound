extends Node


const CART_PX_LENGTH = 23


onready var cart_prefab = load("res://prefab/cart.tscn")


func _ready():
	init(4)


func init(carts: int):
	var last
	for i in range(0, carts):
		var cart = cart_prefab.instance()
		get_node("carts").add_child(cart)
		cart.position.x = CART_PX_LENGTH * i;
		last = i
	var draisine_right = get_node("draisine_right")
	draisine_right.position.x = (last + 1) * CART_PX_LENGTH
	draisine_right.get_node("sprite").frame = 6
	$camera.position.x = (last) * CART_PX_LENGTH / 2

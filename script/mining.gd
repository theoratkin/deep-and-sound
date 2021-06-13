extends Node


const PARTICLE_COLORS = {
	"g" : Color("b37d11"),
	"r" : Color("971b1b"),
	"e" : Color("159b23"),
	"d" : Color("9fdfd5")
}

const PARTICLE_LIFETIME = {
	2 : 1.3,  3 : 1.2, 4 : 1.15, 5 : 1.1,
	6 : 1.04, 7 : .95, 8 : .87,  9 : .78, 10 : .68, 11 : .55
}


onready var train = get_node("/root/world/train")
onready var column = get_node("/root/world/column_tracker")
onready var background = get_node("/root/world/background")
onready var particle = get_node("/root/world/ore_particle")


var ore_pos


func _ready():
	pass


func start():
	if column.ore_pos != null:
		ore_pos = column.ore_pos
		return true
	return false


func end():
	var type = background.mine_ore(ore_pos)
	column.update()
	_emit_paritcle(ore_pos, type)


func _emit_paritcle(pos, type):
	particle.emitting = true
	particle.position = pos * 8 + Vector2(4, 4)
	particle.color = PARTICLE_COLORS[type]
	if train.cart_at(particle.position.x) != null:
		particle.z_index = 0
		particle.lifetime = PARTICLE_LIFETIME[int(pos.y)]
	else:
		particle.z_index = 5
		particle.lifetime = 2
	particle.restart()

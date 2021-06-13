extends TileMap


const FLOOR_HEIGHT = 13

var ore_rarity = 20


# Called when the node enters the scene tree for the first time.
func _ready():
	randomize()
	for x in range(0, 255):
		build_column(x)


func build_column(x):
	var id: int
	for y in range(0, rand_range(3, 13)):
		id = 6
		if y >= 2 and int(rand_range(0, ore_rarity)) == 0:
			id = rand_range(3, 6)
		set_cell(x, FLOOR_HEIGHT - y, id)

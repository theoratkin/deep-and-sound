extends Area2D


var ore: String = ""
var filled = 0
var capacity = 5


func _ready():
	pass


func set_ore(type: String, color: Color):
	ore = type
	$ore.modulate = color


func deposit(amount: int, wait: float):
	if filled + amount > capacity:
		return false
	filled += amount
	$timer.wait_time = wait
	$timer.start()
	return true


func fill(percentage: float):
	$ore.scale.y = 12 * percentage


func _on_body_entered(_body):
	$animation.play("fade")


func _on_body_exited(_body):
	$animation.play_backwards("fade")


func _on_timer_timeout():
	fill(float(filled) / capacity)

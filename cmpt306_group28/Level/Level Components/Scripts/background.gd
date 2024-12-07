extends ParallaxBackground
var speed: float = 10

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_parent().name=="Main":
		scroll_base_offset.x -= getSpeed(speed) * delta
	
func getSpeed(speed: float) -> float:
	var score: int = Gamemanager.score
	
	if (score > 10 && score < 200):
		speed = score
	elif (score >=200):
		speed = 200
	
	return speed

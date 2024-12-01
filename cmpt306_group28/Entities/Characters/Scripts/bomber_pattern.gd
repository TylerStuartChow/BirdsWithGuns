extends AIPath


var up: bool = false;

var timer = 1.5;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x-=delta*100
	if timer <= 0:
		float_to()
		timer = 1.5
	timer -= delta

func float_to()->void:
	if !up:
		position.y = position.y-50
		up = true
	else:
		position.y = position.y+50
		up = false

	

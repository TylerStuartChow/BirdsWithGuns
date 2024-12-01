extends AIPath


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	float_to()
	pass

func float_to()->void:
	position.y = position.y+10
	position.y = position.y-20

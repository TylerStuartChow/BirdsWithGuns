extends Marker2D
class_name AIPath

#once the enemy goes to this point, how long will it stay there before moving on.
@export var wait_time: float

func _ready() -> void:
	#this makes it so that this position is fixed in place and won't move once the enemy moves.
	top_level = true

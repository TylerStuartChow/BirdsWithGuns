extends Marker2D
class_name AIPath

@export var debug: bool

#once the enemy goes to this point, how long will it stay there before moving on.
#@export var wait_time: float = 3
#@export var min_y: float = 0.0
#@export var max_y: float = 600.0
var is_rushing: bool = false
var rush_speed: float = 10


func _ready() -> void:
	$"Debug Icon".visible = debug
	#this makes it so that this position is fixed in place and won't move once the enemy moves.
	#top_level = true
	#position.x = get_parent().get_parent().get_parent().position.x
	#randomize() 
	#position.y = randf_range(min_y, max_y)

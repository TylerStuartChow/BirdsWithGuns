extends AIPath


# Called when the node enters the scene tree for the first time.
@export var min_y: float = 0.0
@export var max_y: float = 600.0

@export var linger_time: float

var timer: float

func _ready() -> void:
	#this makes it so that this position is fixed in place and won't move once the enemy moves.
	top_level = true
	
	#position.x = get_parent().get_parent().get_parent().position.x
	#Maybe change it so that it moves from where it spawns until it's within inside the screen.
	randomY()
	super._ready()

func _physics_process(delta: float) -> void:
	timer += delta
	if timer > linger_time:
		timer = 0
		randomY()

func randomY():
	randomize() 
	position.y = randf_range(min_y, max_y)

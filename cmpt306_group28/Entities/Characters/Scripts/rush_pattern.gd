extends AIPath

@export var linger_time:float = 3
@export var follow_speed: float = 100
@export var max_y_difference: float = 30

var timer: float = 0

var player: Player

func _ready() -> void:
	player = Gamemanager.player
	super._ready()

func _physics_process(delta: float) -> void:
	timer += delta
	
	if timer > linger_time:
		is_rushing = true
	
	if !is_rushing:
		#if it's not rushing in then just follow the player
		if abs(player.position.y-position.y) > max_y_difference:
			position.y = lerp(position.y, player.global_position.y, follow_speed * delta/100)
			
	else:
		position = player.global_position

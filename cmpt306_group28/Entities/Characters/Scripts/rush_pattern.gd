extends AIPath

@export var linger_time:float = 3

var timer: float = 0
var is_rushing: bool = false

func _process(delta: float) -> void:
	if timer > linger_time:
		is_rushing = true
		#var collision = move_and_collide(Vector2(-rush_speed,0))
		#if collision:
			#print("collision")
			#Die()
			#player.health-=10
			#print(player.health)
	timer += delta

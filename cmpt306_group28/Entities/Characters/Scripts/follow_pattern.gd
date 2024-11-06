extends AIPath

@export var follow_speed: float = 100
@export var max_y_difference: float = 40

var player: Player

func _physics_process(delta: float) -> void:
	if player != null:
		if abs(player.position.y-position.y) > max_y_difference:
				position.y = lerp(position.y, player.position.y, follow_speed * delta/100)

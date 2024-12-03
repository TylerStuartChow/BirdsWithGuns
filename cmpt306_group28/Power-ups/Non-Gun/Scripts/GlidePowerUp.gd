extends PowerUp

@export var new_grav: float
@export var new_jump: float

func ActivatePowerUp():
	player.GRAVITY = new_grav
	
	player.JUMP = new_jump
	
func Destroy():
	player.GRAVITY = player.defaultGravity
	player.JUMP = player.defaultJump
	queue_free()

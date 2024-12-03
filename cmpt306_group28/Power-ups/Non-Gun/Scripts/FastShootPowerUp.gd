extends PowerUp

@export var fire_rate_mod: float = 3.0

func ActivatePowerUp():
	player.SpeedUpGuns(fire_rate_mod)
	
func Destroy():
	player.SpeedUpGuns(1.0)
	queue_free()

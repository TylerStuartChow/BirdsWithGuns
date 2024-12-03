extends PowerUp
#Inherits all vars and functions of PowerUp
@export var health_healed = 1

func ActivatePowerUp():
	player.health += health_healed

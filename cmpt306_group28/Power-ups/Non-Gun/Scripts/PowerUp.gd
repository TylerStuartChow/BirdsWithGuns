extends Node
class_name PowerUp

#reference to Player.
var player: Player

#how long until this powerUp runs out
@export var time_total: float

#how many seconds between PowerUp activation.
@export var time_per_exection: float
#how long since the PowerUp was activated.
var time_since_exection: float = 0




#Handles the timers and when the effects of the powerup are called.
func Execute(delta: float):
	#How long between the activation of PowerUpEffects (if it's always on or is one use set time_per_execution to 0)
	time_since_exection += delta
	
	if time_since_exection >= time_per_exection:
		time_since_exection = 0
		if player != null:
			ActivatePowerUp()
		else:
			print("Player reference is null in PowerUp ", name)
	
	#How long the effect lasts. (If the PowerUp is one use only then set this to 0)
	time_total -= delta
	if time_total <= 0:
		Destroy()

#The abstract class. Each PowerUp will inehrit from this class put their functinality into this function.
func ActivatePowerUp():
	pass
	
func Destroy():
	print("PowerUpDestroyed")
	queue_free()

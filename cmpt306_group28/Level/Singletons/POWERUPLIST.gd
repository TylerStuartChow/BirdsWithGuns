extends Node2D

#Drag Scenes from Power-ups/Non-Gun/PowerUp_Scenes into this array.
@export var powerUpList: Array[PackedScene]

var rng = RandomNumberGenerator.new()

#Chooses a random PowerUp from the 
func generatePowerUp() -> PackedScene:
	var rand: int = rng.randi_range(0, powerUpList.size() - 1)
	return powerUpList[rand]

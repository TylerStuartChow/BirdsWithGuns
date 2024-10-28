extends Entity
class_name Player
#inherits:
#-health
#-cur_weapon


func _physics_process(delta: float) -> void:
	get_Input(delta)

func get_Input(delta: float):
	pass

#The Player-specific implementation of the Die() function.
#TODO: Figure out what happens when a player dies.
func Die():
	pass

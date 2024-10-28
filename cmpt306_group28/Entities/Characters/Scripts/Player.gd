extends Entity
class_name Player
#inherits:
#-health
#-cur_weapon

var jump_height: float = 6
var gravity: float = 0.1
var max_gravity: float = 3

func _physics_process(delta: float) -> void:
	move(delta)
	

func move(delta: float):
	if Input.is_action_just_pressed("Jump"):
		velocity.y = -jump_height
	elif velocity.y < max_gravity:
		velocity.y += gravity
		
	move_and_collide(velocity)

#The Player-specific implementation of the Die() function.
#TODO: Figure out what happens when a player dies.
func Die():
	pass

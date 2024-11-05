extends Entity
class_name Player
#inherits:
#-health
#-cur_weapon

@onready var gun_node = $Components/Guns
@onready var powerUp_node = $Components/PowerUps

var JUMP: float = -1000
var GRAVITY: float = 50
var MAX_VELOCITY: float = 600

var is_jumping: bool
var is_floating: bool

func _ready() -> void:
	is_jumping = false
	#when the game starts the player is floating in place. They will need to press the jump button.
	is_floating = true
	if gun_node.get_child_count() > 0:
		cur_weapon = gun_node.get_child(0)

func _physics_process(delta: float) -> void:
	if !is_floating:
		velocity.y += GRAVITY
		
		if velocity.y > MAX_VELOCITY:
			velocity.y = MAX_VELOCITY
		if is_jumping:
			velocity.y = JUMP
			is_jumping = false
	
	
	if Input.is_action_just_pressed("Jump"):
		is_jumping = true
		is_floating = false

	move_and_collide(velocity * delta)

#TODO: Add functionality for powerups.
func SpawnPowerUps(powerup):
	#if there is a powerup inside the Powerup node then delete it.
	if powerUp_node.get_child_count() != 0:
		for child in powerUp_node.get_children():
			queue_free()

#TODO: Add fucntionality for guns.
func SpawnGuns(gun):
	#if there are any guns equipped then delete them.
	if gun_node.get_child_count() != 0:
		for child in gun_node.get_children():
			queue_free()


#The Player-specific implementation of the Die() function.
#TODO: Figure out what happens when a player dies.
func Die():
	pass

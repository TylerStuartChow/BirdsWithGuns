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

#shooting related vars
#@export var bullet_path: PackedScene
const bullet_path = preload("res://Power-ups/Guns/Bullet/Bullet.tscn")
var fire_rate: float = 0.2
var fire_timer: float = 0.0
var facing_direction = Vector2.RIGHT

var isInvincible: bool = false
var invincibleTimer: float = 0.0
var invincibleBlinkTimer: float = 0.0
@export var invincibilityStartTime: float

func _ready() -> void:
	Gamemanager.player = self
	
	is_jumping = false
	#when the game starts the player is floating in place. They will need to press the jump button.
	is_floating = true
	if gun_node.get_child_count() > 0:
		#This is just an enum from the GunList autoload. It just equals 0, so the first gun
		cur_weapon = gun_node.get_child(Gunlist.GUN.PISTOL)
		print("Equipped weapon:", cur_weapon)
	else:
		print("No weapons found in gun_node!")
	
	add_to_group("player")
	

func _physics_process(delta: float) -> void:
	if !is_floating:
		velocity.y += GRAVITY
		
		if velocity.y > MAX_VELOCITY:
			velocity.y = MAX_VELOCITY
		if is_jumping:
			velocity.y = JUMP
			is_jumping = false
	
	off_screen()
	
	if Input.is_action_just_pressed("Jump"):
		is_jumping = true
		is_floating = false

	move_and_collide(velocity * delta)
	
	#code for the rate of shooting
	fire_timer -= delta
	if fire_timer <= 0:
		cur_weapon.shoot(global_position, Vector2. RIGHT)
		
		fire_timer = fire_rate
		
	
	RunPowerUps(delta)
	



func _process(delta: float) -> void:
	if isInvincible:
		invincibleTimer -= delta
		invincibleBlinkTimer -= delta
		
		if (invincibleTimer < 0):
			isInvincible = false
			$Visual.visible = true
		else:
			
			#sprite will blink to show invincibility
			if invincibleBlinkTimer <= 0:
				
				#blink fast when it is about to run out
				if invincibleTimer <= 0.5:
					invincibleBlinkTimer = 0.1
				else:	
					invincibleBlinkTimer = 0.25
				
				#visually blinking
				if $Visual.visible:
					$Visual.visible = false
				else:
					$Visual.visible = true
			


#shoot function for the player
func shoot():
	if cur_weapon:  # Check if the player has an equipped weapon
		cur_weapon.shoot(global_position, facing_direction)

#signal that adds 1 to the score when a bullet hits an enemy
func _on_bullet_hit(enemy):
	Gamemanager.score += 1
	enemy.Die()

#TODO: Add functionality for powerups.
func SpawnPowerUps(powerup: PackedScene):
	#Create an instance of the PowerUp and connect it to the player so that it can modify it.
	var powerupInstance = powerup.instantiate()
	if powerupInstance is PowerUp:
		powerupInstance.player = self
	
	powerUp_node.add_child(powerupInstance)
	
#Does the effect of each PowerUp the player currently has. 
func RunPowerUps(delta: float):
	for child in powerUp_node.get_children():
		if child is PowerUp:
			child.Execute(delta)

func SwitchGuns(gun: Gunlist.GUN):
	cur_weapon = gun_node.get_child(gun)

func off_screen():
	if position.y >= 750:
		Die()
	if position.y <=0:
		position.y = 0

func Hit(damage: int):
	if !isInvincible:
		health -= damage
		if health <= 0:
			Die()
		
		isInvincible = true
		invincibleTimer = invincibilityStartTime
	

#The Player-specific implementation of the Die() function.
func Die():
	Gamemanager.game_over()

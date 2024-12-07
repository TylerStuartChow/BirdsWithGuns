extends Entity
class_name Player
#inherits:
#-health
#-cur_weapon

@onready var gun_node = $Components/Guns
@onready var powerUp_node = $Components/PowerUps
@onready var background_music = $Components/Audio/BackgroundMusic
@onready var wing_flap = $Components/Audio/WingFlap

var JUMP: float = -850
var defaultJump: float 
var GRAVITY: float = 50
var defaultGravity: float
var MAX_VELOCITY: float = 600

var is_jumping: bool
var is_floating: bool

var facing_direction = Vector2.RIGHT
var gun_index: int = 0

#How long you have the guns for.
@export var default_gun_time: float = 10
var gun_time: float = 10

var isInvincible: bool = false
var invincibleTimer: float = 0.0
var invincibleBlinkTimer: float = 0.0
@export var invincibilityStartTime: float
@export var player_hit_sound: AudioStream 


func _ready() -> void:
	defaultGravity = GRAVITY
	defaultJump = JUMP
	
	if background_music:
		background_music.play()
	
	Gamemanager.player = self
	
	is_jumping = false
	#when the game starts the player is floating in place. They will need to press the jump button.
	is_floating = true
	if gun_node.get_child_count() > 0:
		#This is just an enum from the GunList autoload. It just equals 0, so the first gun
		cur_weapon = gun_node.get_child(gun_index)
		print("Equipped weapon:", cur_weapon)
	else:
		print("No weapons found in gun_node!")
	
	add_to_group("player")
	

func _physics_process(delta: float) -> void:
	gun_time -= delta
	if gun_time <= 0:
		SwitchGuns(Gunlist.GUN.PISTOL)
	
	if !is_floating:
		velocity.y += GRAVITY
		
		if velocity.y > MAX_VELOCITY:
			velocity.y = MAX_VELOCITY
		if is_jumping:
			velocity.y = JUMP
			is_jumping = false
	
	off_screen()
	
	if Input.is_action_just_pressed("Jump"):
		wing_flap.play()
		is_jumping = true
		is_floating = false

	move_and_collide(velocity * delta)
	
	cur_weapon.shoot(gun_node.global_position, Vector2. RIGHT)
	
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



#signal that adds 1 to the score when a bullet hits an enemy
func _on_bullet_hit(enemy):
	Gamemanager.score += 1
	enemy.Die()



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
	gun_index = gun
	cur_weapon = gun_node.get_child(gun_index)
	gun_time = default_gun_time
	
#Changes the fire rate of guns
func SpeedUpGuns(amount: float):
	for child in gun_node.get_children():
		if child is Weapon:
			child.fire_rate_mod = amount

func off_screen():
	if position.y >= 640:
		Hit(1)
		is_jumping = true
	if position.y <0:
		position.y = 0

func Hit(damage: int):
	Gamemanager.camera_shake()
	if !isInvincible:
		health -= damage
		play_sound(player_hit_sound, -10)
		
		if health <= 0:
			Die()
		
		isInvincible = true
		invincibleTimer = invincibilityStartTime

#The Player-specific implementation of the Die() function.
func Die():
	if background_music:
		background_music.stop()
		#background_music.stream = null
	Gamemanager.game_over()



func play_sound(sound: AudioStream, volume_db: float = 0.0):
	if sound:
		var audio_player = AudioStreamPlayer.new()
		audio_player.stream = sound
		audio_player.volume_db = volume_db
		get_tree().current_scene.add_child(audio_player)  # Add to the bullet node temporarily
		audio_player.play()
		audio_player.connect("finished", Callable(audio_player, "queue_free"))
		

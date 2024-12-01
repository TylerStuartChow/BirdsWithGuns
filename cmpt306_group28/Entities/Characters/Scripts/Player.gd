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

#const score_label = preload("res://Assets/Visual/Label/ScoreLabel.tscn")
#var score_label_instance: Label

func _ready() -> void:
	Gamemanager.player = self
	
	is_jumping = false
	#when the game starts the player is floating in place. They will need to press the jump button.
	is_floating = true
	if gun_node.get_child_count() > 0:
		cur_weapon = gun_node.get_child(1)
		print("Equipped weapon:", cur_weapon)
	else:
		print("No weapons found in gun_node!")
	
	add_to_group("player")
	

func _physics_process(delta: float) -> void:
	if health <=0:
		Die()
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
	#score_label_instance.add_point(1 * delta)
	#score_label_instance.position = Vector2(10, 10)

#shoot function for the player
func shoot():
	if cur_weapon:  # Check if the player has an equipped weapon
		cur_weapon.shoot(global_position, facing_direction)
	#var bullet = bullet_path.instantiate()
	#
	#var bullet_offset = facing_direction * 50
	#bullet.position = global_position
	#
	#bullet.direction = Vector2.RIGHT
	#bullet.top_level = true
	#bullet.zdex = z_index - 1
	#bullet.shooter = "player"
	#
	#get_tree().current_scene.add_child(bullet)
	#
	#bullet.connect("hit_enemy", Callable(self, "_on_bullet_hit"))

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

#TODO: Add fucntionality for guns.
func SpawnGuns(gun):
	#if there are any guns equipped then delete them.
	if gun_node.get_child_count() != 0:
		for child in gun_node.get_children():
			queue_free()

func off_screen():
	if position.y >= 750:
		Die()
	if position.y <=0:
		position.y = 0


#The Player-specific implementation of the Die() function.
#TODO: Figure out what happens when a player dies.
func Die():
	Gamemanager.game_over()

extends Entity
class_name Enemy
#inherits:
#-health
#-cur_weapon

@onready var gun_node = $Components/Guns
#@onready var audio = $AudioStreamPlayer
#@export var sound: AudioStream

#------Whenever you create a new enemy. Set these values to something in the inspector, not in this script.------
@export var difficulty: int
# had to change this back since it was instantiating null scenes.
const bullet_path = preload("res://Power-ups/Guns/Bullet/Bullet.tscn")
#@export var bullet_path: PackedScene #does the same thing as the commented code above.
@export var is_shooting: bool

#var pathing = preload("res://Entities/Characters/Enemy/MovementPatterns/AIPath.tscn")
#var paths: Array[AIPath]
var pattern: AIPath

var dead: bool = false
var DIFFICULTY = 0


var current_destination: int
var path_wait: float
var is_waiting: bool

var play_explosion: bool = false


var fire_rate: float = 1.0
var fire_timer: float = fire_rate
var facing_direction = Vector2.LEFT
var explotion_timer: int = 1

var player: Player = null
var move_speed = 100
var is_rushing: bool

#vars for exploding enemy
var explosion_rad = Vector2(5,5)
var explosion_spd = 0.1
var explosion_linger=0.5

#------------------For drops
@export var powerUpChance: float = 2.5
@export var gunChance: float = 2.5

const powerUp_path = preload("res://Power-ups/Non-Gun/Collectable.tscn")
const gunDrop_path = preload("res://Power-ups/Guns/GunCollectable.tscn")

@export var gunDrop: Gunlist.GUN = Gunlist.GUN.PISTOL




func _ready() -> void:
	#Gets the reference of the player from the GameManager Singleton
	player = Gamemanager.player
	
	if gun_node.get_child_count() > 0:
		#sets the current weapon to the child of gun_node.
		cur_weapon = gun_node.get_child(0)
	
	#This sets up the enemy's movement path. It makes a list of points that the enemy will visit.
	#for pos in $Components/Path.get_children():
		#if pos is AIPath:
			#paths.append(pos)
	
	if $Components/Path.get_child_count() > 0:
		pattern = $Components/Path.get_child(0)
		pattern.position = position
	
	current_destination = 0
		
	add_to_group("enemies")


#This allows for an enemy to follow the height of the player
#func follow(delta: float) -> void:
	#if abs(player.position.y-position.y) > 40:
			#position.y = lerp(position.y, player.position.y, follow_speed * delta/100)


#func rush(delta: float) -> void:
	#var rush_speed = 10
	#if timer > linger:
		#var collision = move_and_collide(Vector2(-rush_speed,0))
		#if collision:
			#print("collision")
			#Die()
			#player.health-=10
			#print(player.health)
	#timer += delta

func rush(rush_speed: float):
	var collision = move_and_collide(Vector2(-rush_speed,0))
	if collision:
		var collider = collision.get_collider()
		if collider==player:
			hit_player()
	elif is_off_screen():
		Die()

func _physics_process(delta: float) -> void:
	
	if pattern.is_rushing:
		rush(pattern.rush_speed)
	else:
		move(delta)
	
	if pattern.name=="bomberPattern":
		move(delta)
		var speed = Vector2(pattern.speed,0)*delta
		var collision = move_and_slide()
		if position.x<=200 or collision:
			pattern.is_moving=false
			blow_up()
			
			
	#if it's an enemy that can shoot.
	if is_shooting:
		fire_timer -= delta
		if fire_timer <= 0:
			cur_weapon.shoot(gun_node.global_position, -Vector2. RIGHT)
			fire_timer = fire_rate

func is_off_screen() -> bool:
	var viewport_rect = get_viewport_rect()
	return !viewport_rect.has_point(global_position)

#func shoot():
	#if cur_weapon:
		## Use the weapon's shoot method, passing the enemy's position and direction
		#cur_weapon.shoot(global_position, -Vector2.RIGHT)  # Enemies shoot left
	#else:
		#print("Enemy has no weapon equipped!")


func move(delta: float):
	#position = position.move_toward(paths[current_destination].position, move_speed * delta)
	position = position.move_toward(pattern.position, move_speed * delta)
	#pass

func blow_up():
	if $Area2D.overlaps_body(player):
		$CollisionShape2D.disabled = true
		$Area2D/CollisionShape2D.disabled=true
		player.Hit(1)
	
	#play_sound()
	
	if !play_explosion:
		$Visual/AnimationPlayer.play("BlowUp")
	self.scale = self.scale.cubic_interpolate(explosion_rad,self.scale,explosion_rad,explosion_spd)
	if self.scale.distance_to(explosion_rad)<explosion_linger:
		Die()

#func play_sound():
	#
	#if sound: 
		#var audio_player = AudioStreamPlayer.new()
		#audio_player.stream = sound
		#add_child(audio_player)
		#audio_player.volume_db = -19
		#audio_player.play()
		#audio_player.connect("finished", Callable(audio_player, "queue_free"))

func hit_player():
	print("collision")
	Die()
	player.Hit(1)

func Die():
	#powerUpChance = clampi(powerUpChance, 0, 100)
	#gunChance = clampi(gunChance, 0 , 100)
	
	#Just in case the chance is somehow set to greater than 100.
	#if ((powerUpChance + gunChance) > 100):
		#powerUpChance = 50
		#gunChance = 50
	
	var rand = RandomNumberGenerator.new()
	var rng = rand.randi_range(0, 100)
	
	#Determines if the enemy should spawn a powerUp or a gun.
	if (rng <= powerUpChance):
		SpawnPowerUp()
	elif (rng <= (powerUpChance + gunChance) and rng > powerUpChance):
		SpawnGun()
	
	queue_free()
	
func SpawnPowerUp():
	#Spawn a power up collectable on Enemy's position.
	var powerUp: collectable = powerUp_path.instantiate()
	powerUp.position = position
	get_tree().current_scene.call_deferred("add_child", powerUp)
func SpawnGun():
	#Spawn a gun collectable on Enemy's position
	var gun:Gun_Collectable = gunDrop_path.instantiate()
	gun.position = position
	gun.type = gunDrop
	get_tree().current_scene.call_deferred("add_child", gun)

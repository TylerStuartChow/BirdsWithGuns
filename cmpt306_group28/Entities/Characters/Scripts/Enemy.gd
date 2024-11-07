extends Entity
class_name Enemy
#inherits:
#-health
#-cur_weapon

@onready var gun_node = $Components/Guns

#------Whenever you create a new enemy. Set these values to something in the inspector, not in this script.------
@export var difficulty: int
#const bullet_path = preload("res://Power-ups/Guns/Bullet/Bullet.tscn")
@export var bullet_path: PackedScene #does the same thing as the commented code above.

#var pathing = preload("res://Entities/Characters/Enemy/MovementPatterns/AIPath.tscn")
#var paths: Array[AIPath]
var pattern: AIPath

var dead: bool = false
var DIFFICULTY = 0

var current_destination: int
var path_wait: float
var is_waiting: bool


var fire_rate: float = 0.7
var fire_timer: float = 0.0
var facing_direction = Vector2.LEFT
var timer_for_wait: int = 0

var player: Player = null
#var follow_speed = 100
#var timer = 0
#var linger = 3
var move_speed = 100
#var rush_speed = 10
var is_rushing: bool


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
		hit_player()
	elif is_off_screen():
		Die()

func _physics_process(delta: float) -> void:
	#var enemy_type = self.name
	#if player:
		#if (enemy_type == "Rushing_enemy"):
			#DIFFICULTY = 1
			#follow(delta)
			#rush(delta)
		#if (enemy_type == "Shooting_enemy"):
			#DIFFICULTY = 2
			#
			#var pos = pathing.instantiate()
			#$Components/Path.add_child(pos)
			#for i in $Components/Path.get_children():
				#if i is AIPath:
					#paths.append(i)
			#shoot()
			#follow_path(delta)
	
	if pattern.is_rushing:
		rush(pattern.rush_speed)
	else:
		move(delta)
	
	
	
	if self.name == "Shooting_enemy":
		fire_timer -= delta
		if fire_timer <= 0:
			shoot()
			fire_timer = fire_rate

#The enemy will move towards the current path is on the list of paths.
#When it arrives to the current path it will wait there for how many 
#seconds that AIpath's wait time is (It can be set in the editor)
#After that time is up then it moves to the next path

#func follow_path(delta: float):
	#Each different AIPath can have some wait time before moving onto the next AIPath
	#I think for the most part there won't be a wait time.
	
	#if is_waiting:
		#path_wait -= delta
		#if path_wait <= 0:
			#is_waiting = false
	#
	#else:
		#if global_position != paths[current_destination].position:
			#move(delta)
		#else:
			#path_wait = paths[current_destination].wait_time
			#is_waiting = true
			#current_destination += 1
			#
			#if current_destination > paths.size() - 1:
				#current_destination = 0

func is_off_screen() -> bool:
	var viewport_rect = get_viewport_rect()
	return !viewport_rect.has_point(global_position)

func shoot():
	var bullet = bullet_path.instantiate()
	
	var bullet_offset = facing_direction * 50
	bullet.position = global_position
	
	bullet.direction = -Vector2.RIGHT
	bullet.zdex = z_index - 1
	if bullet._on_body_entered(player):
		hit_player()
	get_tree().current_scene.add_child(bullet)


func move(delta: float):
	#position = position.move_toward(paths[current_destination].position, move_speed * delta)
	position = position.move_toward(pattern.position, move_speed * delta)
	#pass

func hit_player():
	print("collision")
	Die()
	player.health-=30
	print(player.health)

func Die():
	queue_free()

extends Entity
class_name Enemy
#inherits:
#-health
#-cur_weapon

@onready var gun_node = $Components/Guns
#@onready var collision = $CollisionShape2D
#var paths: Array[AIPath]

var current_destination: int

var path_wait: float
var is_waiting: bool

var player = null
var follow_speed = 100
var timer = 0
var linger = 3


func _ready() -> void:
	player = get_parent().get_node("Player")
	
	var collision = move_and_collide(Vector2(0, -10))  # Adjust direction as needed
	if collision:
		print("Collision detected with:", collision.get_collider().name)
		
	if gun_node.get_child_count() > 0:
		#sets the current weapon to the child of gun_node.
		cur_weapon = gun_node.get_child(0)
	
	#This sets up the enemy's movement path. It makes a list of points that the enemy will visit.
	#for pos in $Components/Path.get_children():
		#if pos is AIPath:
			#paths.append(pos)
	
	current_destination = 0


#This allows for an enemy to follow the height of the player
func follow(delta: float) -> void:
	if abs(player.position.y-position.y) > 40:
			position.y = lerp(position.y, player.position.y, follow_speed * delta/100)


func rush(delta: float) -> void:
	var rush_speed = 10
	if timer > linger:
		position.x -= rush_speed
	timer += delta

#While no health exists just a-almost-stub func for coliding with rushing enemy type
func _on_body_entered(body):
	if body.is_in_group("Player"):
		body.take_damage(10)

func _physics_process(delta: float) -> void:
		if player:
			follow(delta)
			rush(delta)
	
	#follow_path(delta)

#The enemy will move towards the current path is on the list of paths.
#When it arrives to the current path it will wait there for how many 
#seconds that AIpath's wait time is (It can be set in the editor)
#After that time is up then it moves to the next path

func follow_path(delta: float):
	if is_waiting:
		path_wait -= delta
		if path_wait <= 0:
			is_waiting = false
	
	#else:
		#if global_position != paths[current_destination].position:
			#move()
		#else:
			#path_wait = paths[current_destination].wait_time
			#is_waiting = true
			#current_destination += 1
			
			#if the enemy reaches the end of its path, then it dies.
			#Not sure if this is what we want, but it can be changed later.
			#if current_destination > paths.size():
				#Die()

func move():
	#move to paths[current_destination].position
	pass

func Die():
	pass

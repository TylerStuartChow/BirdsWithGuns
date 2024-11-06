extends Entity
class_name Enemy
#inherits:
#-health
#-cur_weapon

@onready var gun_node = $Components/Guns

var paths: Array[AIPath]

var current_destination: int

var path_wait: float
var is_waiting: bool

const bullet_path = preload("res://Power-ups/Guns/Bullet/Bullet.tscn")
var fire_rate: float = 0.7
var fire_timer: float = 0.0
var facing_direction = Vector2.LEFT

func _ready() -> void:
	if gun_node.get_child_count() > 0:
		#sets the current weapon to the child of gun_node.
		cur_weapon = gun_node.get_child(0)
	
	#This sets up the enemy's movement path. It makes a list of points that the enemy will visit.
	for pos in $Components/Path.get_children():
		if pos is AIPath:
			paths.append(pos)
	
	current_destination = 0
	
	add_to_group("enemies")

func _physics_process(delta: float) -> void:
	follow_path(delta)
	
	fire_timer -= delta
	if fire_timer <= 0:
		shoot()
		fire_timer = fire_rate

#The enemy will move towards the current path is on the list of paths.
#When it arrives to the current path it will wait there for how many 
#seconds that AIpath's wait time is (It can be set in the editor)
#After that time is up then it moves to the next path
func follow_path(delta: float):
	if is_waiting:
		path_wait -= delta
		if path_wait <= 0:
			is_waiting = false
	
	else:
		if global_position != paths[current_destination].position:
			move()
		else:
			path_wait = paths[current_destination].wait_time
			is_waiting = true
			current_destination += 1
			
			#if the enemy reaches the end of its path, then it dies.
			#Not sure if this is what we want, but it can be changed later.
			if current_destination > paths.size():
				Die()

func move():
	#move to paths[current_destination].position
	pass

func shoot():
	var bullet = bullet_path.instantiate()
	
	var bullet_offset = facing_direction * 50
	bullet.position = global_position
	
	bullet.direction = Vector2.RIGHT
	bullet.top_level = true
	bullet.zdex = z_index - 1
	
	get_tree().current_scene.add_child(bullet)

func Die():
	pass

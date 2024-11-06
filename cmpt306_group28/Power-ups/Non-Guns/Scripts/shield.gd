extends Entity
class_name Non_gun


var speed: int = 10
var player = null
var timer = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_parent().get_node("Player")
	
	#pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if timer > 0:
		timer -= delta
		if timer <= 0:
			player.get_node("CollisionShape2D").disabled = false
			timer = 0

func shield():
	player.get_node("CollisionShape2D").disabled = true
	
func _physics_process(delta: float) -> void:
	var collision = move_and_collide(Vector2(-speed,0))
	if collision:
		if self.name == "Shield":
			Die()
			shield()
			timer = 5

			
func Die():
	queue_free()

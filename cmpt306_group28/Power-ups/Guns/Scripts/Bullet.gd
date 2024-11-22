extends Area2D
class_name Bullet

@export var speed: float = 1000.0
@export var direction: Vector2 = Vector2.RIGHT
var zdex: int
signal hit_enemy

func _ready() -> void:
	top_level = true
	z_index = zdex
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float):
	position += direction * speed * delta
	
	if is_off_screen():
		queue_free()

#function to remove the bullet once its off screen
func is_off_screen() -> bool:
	var viewport_rect = get_viewport_rect()
	return !viewport_rect.has_point(global_position)

#function to signal when a bullet hits an enemy
func _on_body_entered(body):
	if body.is_in_group("enemies"):
		if body is Enemy:
			body.Die()
		#emit_signal("hit_enemy", body)
		queue_free()  # Remove the bullet

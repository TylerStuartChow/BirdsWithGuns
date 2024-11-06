extends Area2D

@export var speed: float = 1000.0
@export var direction: Vector2 = Vector2.RIGHT
var zdex: int

func _ready() -> void:
	z_index = zdex

func _physics_process(delta: float):
	position += direction * speed * delta
	
	if is_off_screen():
		queue_free()

func is_off_screen() -> bool:
	var viewport_rect = get_viewport_rect()
	return !viewport_rect.has_point(global_position)

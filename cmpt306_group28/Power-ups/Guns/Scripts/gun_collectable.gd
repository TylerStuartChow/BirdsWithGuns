extends Area2D
class_name Gun_Collectable

@export var type:Gunlist.GUN = Gunlist.GUN.PISTOL
@export var textures: Array[Texture2D]

var timer: float = 20

func _ready() -> void:
	$Visual/Sprite2D.texture = textures[type]

#The collectible will move to the left every frame.
func _process(delta: float) -> void:
	position.x -= delta * get_speed()
	
	timer -= delta
	#if this has existed for 20 seconds then delete it.
	if timer <= 0:
		queue_free()
	
#TODO: Need to make collectibles ramp up in speed based on the background speed.
func get_speed() -> int:
	return 100

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		print("Entered!")
		body.SwitchGuns(type)
		queue_free()

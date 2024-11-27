extends Area2D
class_name  collectable

var speed: int

var powerUp

#The collectible will move to the left every frame.
func _process(delta: float) -> void:
	position.x -= delta * get_speed()
	
#TODO: Need to make collectibles ramp up in speed based on the background speed.
func get_speed() -> int:
	return 100

#When the player enters the area it will spawn the powerUp in the player.
func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		print("Player in")

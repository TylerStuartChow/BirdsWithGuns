extends Node2D

@export var player: Player 

func _process(delta: float) -> void:
	rotation = clampf(player.velocity.y * 2, -2*PI, 2*PI) * delta

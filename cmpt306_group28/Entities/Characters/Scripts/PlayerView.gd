extends Node2D

@export var player: Player 
@onready var animPlayer: AnimationPlayer = $AnimationPlayer
@onready var gunSprite: Sprite2D = $GunSprite

func _ready() -> void:
	idleAnim()

func _process(delta: float) -> void:
	gunSprite.frame = player.gun_index
	
	rotation = clampf(player.velocity.y * 0.01, -2.0*PI, 2.0*PI) * delta
	if(player.is_jumping):
		flyAnim()

func idleAnim():
	animPlayer.play("Idle")
func flyAnim():
	animPlayer.play("Fly")

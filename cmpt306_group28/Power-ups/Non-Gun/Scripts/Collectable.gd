extends Area2D
class_name  collectable

#How fast it moves across the screen. Based on background speed.
var speed: int

var powerUpScene: PackedScene
var powerup: PowerUp

var timer: float = 20
@export var power_up_sound: AudioStream


func _ready() -> void:
	createPowerUp()

func createPowerUp():
	powerUpScene = PowerUpList.generatePowerUp()
	var _powerup = powerUpScene.instantiate()
	$Visual.add_child(_powerup)
	
	#this just checks that the scene that PowerUpList is giving us is actually in PowerUp class
	if _powerup is PowerUp:
		powerup = _powerup
	else:
		$Visual.get_child(0).queue_free()
		createPowerUp()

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

#When the player enters the area it will spawn the powerUp in the player.
func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		var audio_player = AudioStreamPlayer.new()
		audio_player.stream = power_up_sound
		print("Entered!")
		body.SpawnPowerUps(powerUpScene)
		queue_free()

func play_sound(sound: AudioStream):
	if sound:
		print("sound emitted")
		var audio_player = AudioStreamPlayer.new()
		audio_player.stream = sound
		audio_player.volume_db = 100
		add_child(audio_player)
		audio_player.play()
		audio_player.connect("finished", Callable(audio_player, "queue_free"))

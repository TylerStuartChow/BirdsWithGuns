extends Area2D
class_name Bullet

@export var speed: float
@export var direction: Vector2 = Vector2.RIGHT
@export var enemy_hit_sound: AudioStream  # Sound to play when an enemy is hit
@export var player_hit_sound: AudioStream 
var enemy_bullet_sprite_path: String = "res://Assets/Visual/PowerUps/EnemyBullet.png"
var player_bullet_sprite_path: String = "res://Assets/Visual/PowerUps/Bullet.png"
var zdex: int
signal hit_enemy

var timer_to_collide: float = 0.05
var ready_to_collide: bool = false

var shooter: String

func _ready() -> void:
	#if $Sprite2D:
		#if shooter == "player":
			#$Sprite2D.texture = load(player_bullet_sprite_path)  # Load player bullet texture
		#elif shooter == "enemy":
			#$Sprite2D.texture = load(enemy_bullet_sprite_path) 
	
	top_level = true
	z_index = zdex
	
	

func _physics_process(delta: float):
	if timer_to_collide > 0:
		timer_to_collide -= delta
	else:
		ready_to_collide = true
	if ready_to_collide:
		position += direction * speed * delta
	if is_off_screen():
		queue_free()
	

#function to remove the bullet once its off screen
func is_off_screen() -> bool:
	var viewport_rect = get_viewport_rect()
	return !viewport_rect.has_point(global_position)

#function to signal when a bullet hits an enemy
func _on_body_entered(body):
	if ready_to_collide:
		if body.is_in_group("enemies") and shooter == "player":
			play_sound(enemy_hit_sound, -5)
			emit_signal("hit_enemy", body)
			queue_free()  # Remove the bullet
		elif (body is Player) and shooter == "enemy":
			#play_sound(player_hit_sound, -10)
			body.Hit(1)
			queue_free()

func play_sound(sound: AudioStream, volume_db: float = 0.0):
	if sound:
		var audio_player = AudioStreamPlayer.new()
		audio_player.stream = sound
		audio_player.volume_db = volume_db
		get_tree().current_scene.add_child(audio_player)  # Add to the bullet node temporarily
		audio_player.play()
		audio_player.connect("finished", Callable(audio_player, "queue_free"))
		

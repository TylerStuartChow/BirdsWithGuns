extends Node
class_name Weapon

const bullet_path = preload("res://Power-ups/Guns/Bullet/Bullet.tscn")
const enemy_bullet_path = preload("res://Power-ups/Guns/Bullet/EnemyBullet.tscn")

@export var fire_rate: float = 0.5  # Time between shots
@export var bullet_speed: float = 1000.0  # Speed of the bullet
@export var ammo_per_shot: int = 1  # Number of bullets per shot
@export var spread_angle: float = 0.0  # Spread angle in degrees (for shotgun-like weapons)
@export var shooter_type: String # "player" or "enemy"
@export var sound: AudioStream
@export var soundVolume: int
var bullet: Bullet

var fire_timer: float = 0.0
var fire_rate_mod: float = 1.0

func _process(delta: float) -> void:
	if fire_timer > 0:
		fire_timer -= delta * fire_rate_mod

func shoot(position: Vector2, direction: Vector2):
	if fire_timer > 0:
		return
	
	for i in range(ammo_per_shot):
		if shooter_type == "player":
			bullet = bullet_path.instantiate() as Bullet
		elif shooter_type == "enemy":
			bullet = enemy_bullet_path.instantiate() as Bullet 
		else:
			return
		
		bullet.position = position
		
		var angle = deg_to_rad(spread_angle * (i - ammo_per_shot / 2))
		var spread_direction = direction.rotated(angle).normalized()
		
		
		bullet.direction = spread_direction
		bullet.speed = bullet_speed
		bullet.shooter = shooter_type
		bullet.connect("hit_enemy", Callable(self, "_on_hit_enemy"))
		
		get_tree().current_scene.add_child(bullet)
	
	play_sound()
	
	fire_timer = fire_rate
	

func play_sound():
	if sound:
		var audio_player = AudioStreamPlayer.new()
		audio_player.stream = sound
		audio_player.volume_db = soundVolume
		add_child(audio_player)
		audio_player.play()
		audio_player.connect("finished", Callable(audio_player, "queue_free"))

func _on_hit_enemy(enemy_body):
	Gamemanager.score += 1
	enemy_body.Die()

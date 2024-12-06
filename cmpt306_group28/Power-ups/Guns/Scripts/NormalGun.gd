extends Weapon


func _process(delta: float):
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
		bullet.direction = direction.rotated(angle).normalized()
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
		audio_player.seek(0.39)
		audio_player.connect("finished", Callable(audio_player, "queue_free"))

func _on_hit_enemy(enemy_body):
	Gamemanager.score += 1
	enemy_body.Die()

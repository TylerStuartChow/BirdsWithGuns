extends CharacterBody2D
class_name Entity

@export var health: int
@export var cur_weapon: Weapon



#This function will get called by a Bullet when it collides with an Entity.
func Hit(damage: int):
	health -= damage
	if health <= 0:
		Die()

#How Entities die vary depending on whether they're the Player or Enemy
func Die():
	pass

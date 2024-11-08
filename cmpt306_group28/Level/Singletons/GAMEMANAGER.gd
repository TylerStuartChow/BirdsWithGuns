extends Node

#some variables that we want to make accesible to everyone.
var score: int
var player: Player
var is_game_started: bool = false
var is_game_over: bool = false

@onready var spawner = get_node("Spawner")

func game_start():
	if is_game_started:
		spawner.paused = false
		player.paused = false
	if !is_game_started:
		spawner.paused = true
		player.paused = true

func game_over():
	is_game_over=true
	print("GAME OVER")
	get_tree().paused = true
	

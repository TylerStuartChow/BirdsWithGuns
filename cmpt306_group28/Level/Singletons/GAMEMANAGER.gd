extends Node

#some variables that we want to make accesible to everyone.


var score: int
var player: Player
var is_game_started: bool = false
var is_game_over: bool = false


func _process(delta: float) -> void:
	game_start()
	
	

func game_start():
	if is_game_started:
		get_tree().paused=false
	if !is_game_started:
		score = 0
		get_tree().paused=true

func game_over():
	is_game_over=true
	print("GAME OVER")
	get_tree().paused = true
	

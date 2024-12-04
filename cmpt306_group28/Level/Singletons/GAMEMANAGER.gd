extends Node

#some variables that we want to make accesible to everyone.


var score: int
var highScore: int
var saveFilePath = "user://SaveData" #saves the file is in user/AppData/Roaming/Godot/app_userdata/cmpt306_group28

var player: Player
var is_game_started: bool = false
var is_game_over: bool = false

func _ready() -> void:
	# running anything that should only run once

	LoadFile()
	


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
	
	var audio_player = AudioStreamPlayer.new()
	audio_player.stream = preload("res://Assets/Audio/music/retro track 2.wav")
	add_child(audio_player)  # Add the audio player to the current node
	audio_player.play()  # Play the sound
	
	#updating the high score and score
	if score > highScore: 
		highScore = score
		SaveFile()
	
	get_tree().paused = true
	



func SaveFile():
	var file = FileAccess.open(saveFilePath, FileAccess.WRITE)
	file.store_var(highScore)
	file.close()
	print("saved data")


func LoadFile():
	if FileAccess.file_exists(saveFilePath):
		var file = FileAccess.open(saveFilePath, FileAccess.READ)
		highScore = file.get_var(highScore)
		file.close()
		print("loaded save data")
		
	else:
		highScore = 0
		print("file doesn't exist")
	
	

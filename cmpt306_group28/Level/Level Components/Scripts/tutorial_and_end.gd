extends Label

var time_passed: float = 0.0
var timer: float = 0.5
var game_over_screen = preload("res://Level/Level Components/Game_Over_menu.tscn")

func _ready() -> void:
	get_parent().get_parent().get_node("TouchScreenButton").visible = true;


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#if text == "":
	#	$ColorRect.visible = false
	#else:
	#	$ColorRect.visible = true
	
	if Input.is_action_just_pressed("Jump"):
		text = ""
		if timer > 0:
			text = "Press Spacebar or tap to flap"
		Gamemanager.is_game_started = true
		get_tree().paused=false
	
	if Gamemanager.is_game_over:
		#text = "Game over" + "\n" + "Your Score: " + str(Gamemanager.score) +  "\n" + "Press Spacebar or tap to try again"
		var overlay = game_over_screen.instantiate();
		add_child(overlay)
		get_parent().get_parent().get_node("TouchScreenButton").visible=false;
		
		#get_node("GameOver").paused=true;
		if Input.is_action_just_pressed("Jump"):
			get_tree().reload_current_scene()
			Gamemanager.is_game_over=false
			Gamemanager.is_game_started=false
			Gamemanager.score = 0
		
	timer-=delta

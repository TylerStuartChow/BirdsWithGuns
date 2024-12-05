extends Label

var time_passed: float = 0.0
var timer: float = 2

#func _ready() -> void:



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if text == "":
		$ColorRect.visible = false
	else:
		$ColorRect.visible = true
	
	if Input.is_action_just_pressed("ui_select"):
		text = ""
		if timer > 0:
			text = "Press Spacebar to flap"
		Gamemanager.is_game_started = true
		get_tree().paused=false
	if Gamemanager.is_game_over:
		text = "Game over"
		if Input.is_action_just_pressed("ui_select"):
			get_tree().reload_current_scene()
			Gamemanager.is_game_over=false
			Gamemanager.is_game_started=false
	timer-=delta

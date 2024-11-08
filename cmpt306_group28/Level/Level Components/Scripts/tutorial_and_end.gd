extends Label

var time_passed: float = 0.0


#func _ready() -> void:



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_select"):
		text = ""
		Gamemanager.is_game_started = true
		get_tree().paused=false
	if Gamemanager.is_game_over:
		text = "Game over"

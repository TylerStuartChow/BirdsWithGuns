extends CanvasLayer

var time_passed: float = 0.0

func _ready() -> void:
	$HighScoreLabel.text = "High Score: " + str(Gamemanager.highScore)
	$ScoreLabel.text = "Your Score: " + str(Gamemanager.score)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_passed += delta
	
	# updating score label
	if time_passed >= 1.0:
		time_passed = 0.0
		add_point(1)
	
	if get_parent().name=="Main":
		displayUI()
	
	


func add_point(points: int = 1):
	Gamemanager.score += points

func displayUI() -> void:
	$ScoreLabel.text = "Score: " + str(Gamemanager.score)
	
	$HealthLabel.text = "HP: " + str(Gamemanager.player.health)
	
	
	
	
	


func _on_back_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://Level/Level Components/main_menu.tscn")


func _on_try_again_pressed() -> void:
	Gamemanager.is_game_over = false;
	Gamemanager.score = 0;
	get_tree().reload_current_scene()

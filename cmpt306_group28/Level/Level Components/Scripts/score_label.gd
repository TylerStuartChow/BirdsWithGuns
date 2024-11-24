extends Label

var time_passed: float = 0.0



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time_passed += delta
	
	if time_passed >= 1.0:
		time_passed = 0.0
		add_point(1)
	
	displayUI()
	


func add_point(points: int = 1):
	Gamemanager.score += points
	#text = "Score: " + str(Gamemanager.score) + "\nHP: " + str(Gamemanager.player.health)

func displayUI() -> void:
	text = "Score: " + str(Gamemanager.score) + "\nHP: " + str(Gamemanager.player.health)
	

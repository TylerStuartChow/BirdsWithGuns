extends Control



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass


func _on_button_pressed() -> void:
	Gamemanager.is_game_over=false
	Gamemanager.is_game_started=false
	Gamemanager.score = 0
	get_tree().change_scene_to_file("res://Level/Level Components/main.tscn")
	


func _on_high_score_pressed() -> void:
	get_tree().change_scene_to_file("res://Level/Level Components/High_score_menu.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_info_pressed() -> void:
	get_tree().change_scene_to_file("res://Level/Level Components/info_menu.tscn")


func _on_back_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://Level/Level Components/main_menu.tscn")

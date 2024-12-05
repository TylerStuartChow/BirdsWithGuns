extends Camera2D
class_name GameCamera


func _ready() -> void:
	Gamemanager.camera = self

func shake():
	$AnimationPlayer.play("Shake")

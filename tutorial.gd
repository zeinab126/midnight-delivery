extends Control

func _ready():
	$StartButton.pressed.connect(start_game)
func start_game():
	get_tree().change_scene_to_file("res://main1.tscn")

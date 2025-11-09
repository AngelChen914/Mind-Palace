extends Node2D

@onready var start_game = $startButton

func _ready():
	start_game.pressed.connect(start_mind_palace)
	
func start_mind_palace():
	get_tree().change_scene_to_file("res://Scenes/character_body_2d.tscn")

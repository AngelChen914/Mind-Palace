extends Node2D

@onready var door = $doorButton
@onready var dialogue = $TextBox
@onready var game = $startMiniGame
@onready var more = $searchMore
@onready var keyButton = $keyButton

var typing_speed = 0.02
var is_typing = false

func _ready():
	Scene1.successful_hits = 0
	door.pressed.connect(open_door)
	game.pressed.connect(start_game)
	more.pressed.connect(more_options)
	keyButton.pressed.connect(key_pressed)

func open_door():
	if (Scene1.keyFound):
		reveal_text("You found the key! You have saved the victim's son.")
	else:
		reveal_text("You think of breaking the door open.")
		await get_tree().create_timer(1.5).timeout
		game.visible = true
		more.visible = true

func start_game():
	more.visible = false
	$startMiniGame/game/backgroundbar.visible = true
	$startMiniGame/game/bar.visible = true
	$startMiniGame/game/target.visible = true
	$startMiniGame/game/pointer.visible = true
	$startMiniGame/game.set_process(true)
	dialogue.text = "Click the space bar to hit the door " + str(10 - Scene1.successful_hits) + " times to save the child. If you miss, the speed and difficulty will increase."
	
	if (Scene1.successful_hits == 10):
		game.visible = false
		reveal_text("You have successfully hit the door open! You have saved the victim's son.")
		await get_tree().create_timer(4).timeout
		get_tree().change_scene_to_file("res://Scenes/start.tscn")

func more_options():
	reveal_text("Click on the key when you find it to save the child.")
	more.visible = false
	game.visible = false
	
func key_pressed():
	Scene1.keyFound = true
	open_door()
	
func reveal_text(text_to_show):
	is_typing = true
	dialogue.text = ""
	
	for i in text_to_show.length():
		dialogue.text += text_to_show[i]
		await get_tree().create_timer(typing_speed).timeout
		
		if not is_typing:
			return
			
	is_typing = false

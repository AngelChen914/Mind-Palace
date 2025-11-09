extends Sprite2D

@onready var dialogue = $TextBox
@onready var knife = $knifebutton
@onready var body = $bodybutton
@onready var six = $sixbutton
@onready var initials = $initialsbutton
@onready var movetofront = $ChangeLocation
@onready var movetostation = $ChangeLocation2

var full_text: =""
var typing_speed: =0.02
var is_typing: =false
var clickable = true

func _ready():
	knife.pressed.connect(_knife_pressed)
	body.pressed.connect(_body_pressed)
	six.pressed.connect(_six_pressed)
	initials.pressed.connect(_initials_pressed)
	movetofront.pressed.connect(_movetofront_pressed)
	movetostation.pressed.connect(_movetostation_pressed)
	
func _knife_pressed():
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "There are three knives on the knife holder. Is it possible that one is missing?"
	reveal_text(full_text)
	await get_tree().create_timer(3).timeout
	
func _body_pressed():
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "The female victim bled out here."
	reveal_text(full_text)
	await get_tree().create_timer(3).timeout
	
func _six_pressed():
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "There is a number 6 magnet on the fridge."
	reveal_text(full_text)
	await get_tree().create_timer(3).timeout
	
func _initials_pressed():
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "There seems to be something written on the dishwasher. Could this be a message from the victim? What could the letters mean?"
	reveal_text(full_text)
	Scene1.initialsGotten=true
	await get_tree().create_timer(3).timeout
	
func _movetofront_pressed():
	get_tree().change_scene_to_file("res://Scenes/scene_4.tscn")

func _movetostation_pressed():
	get_tree().change_scene_to_file("res://Scenes/scene_5.tscn")
	
func reveal_text(text_to_show):
	is_typing = true
	dialogue.text = ""
	
	for i in text_to_show.length():
		dialogue.text += text_to_show[i]
		await get_tree().create_timer(typing_speed).timeout
		
		if not is_typing:
			return
			
	is_typing = false

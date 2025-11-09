extends Sprite2D

@onready var dialogue = $TextBox
@onready var tag = $tagButton
@onready var shoe = $shoeButton
@onready var trash = $trashButton
@onready var insidehouse = $InsideHouse
@onready var station = $Station

var full_text: =""
var typing_speed: =0.02
var is_typing: =false
var clickable = true

func _ready():
	tag.pressed.connect(_tag_pressed)
	shoe.pressed.connect(_shoe_pressed)
	trash.pressed.connect(_trash_pressed)
	insidehouse.pressed.connect(_insidehouse_pressed)
	station.pressed.connect(_station_pressed)

func _insidehouse_pressed():
	get_tree().change_scene_to_file("res://Scenes/scene_3.tscn")
	
func _station_pressed():
	get_tree().change_scene_to_file("res://Scenes/scene_5.tscn")
	
func _tag_pressed():
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "The tag has the name Daisy and the number: 123-320-9876"
	Scene1.dogTagGotten=true
	reveal_text(full_text)
	await get_tree().create_timer(3).timeout
	
func _shoe_pressed():
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "The shoe seems to be a child's shoe. Could this be the shoe of the victim's son?"
	reveal_text(full_text)
	Scene1.shoeGotten=true
	await get_tree().create_timer(3).timeout
	
func _trash_pressed():
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "There is a bloody knife inside the trash can. Could the murderer have left their fingerprints?"
	reveal_text(full_text)
	Scene1.knifeGotten=true
	await get_tree().create_timer(3).timeout

func reveal_text(text_to_show):
	is_typing = true
	dialogue.text = ""
	
	for i in text_to_show.length():
		dialogue.text += text_to_show[i]
		await get_tree().create_timer(typing_speed).timeout
		
		if not is_typing:
			return
			
	is_typing = false

#extends Node
extends Sprite2D

@onready var dialogue = $textBox
@onready var optiona = $optA
@onready var optionb = $optB

var full_text: =""
var typing_speed: =0.02
var is_typing: =false
var clickable = true

func _ready():
	optiona.pressed.connect(_option_a_pressed)
	optionb.pressed.connect(_option_b_pressed)
	
func _option_a_pressed():
	optionb.disabled=true
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		optiona.disabled=true
		return
		
	full_text = "You go to the given address immediately."
	reveal_text(full_text)
	optiona.disabled=true
	await get_tree().create_timer(3).timeout
	get_tree().change_scene_to_file("res://Scenes/scene_2.tscn")
	
func _option_b_pressed():
	optiona.disabled=true
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		optionb.disabled=true
		return
		
	full_text = "You head to the given address after completing a few other things on your itinerary."
	reveal_text(full_text)
	optionb.disabled=true
	await get_tree().create_timer(3).timeout
	get_tree().change_scene_to_file("res://Scenes/scene_2.tscn")
	
func reveal_text(text_to_show):
	is_typing = true
	dialogue.text = ""
	
	for i in text_to_show.length():
		dialogue.text += text_to_show[i]
		await get_tree().create_timer(typing_speed).timeout
		
		if not is_typing:
			return
			
	is_typing = false

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if is_pixel_opaque(get_local_mouse_position()):
				if clickable:
					clickable = false
					on_button_pressed()

func on_button_pressed():
	$dialogueBox.visible = true
	if is_typing:
		dialogue.text = "There's been a kidnapping at 99 Shady Lane. Please come immediately. We will fill you in on everything we know when you arrive."
		is_typing = false
		optiona.visible = true
		optionb.visible = true
		return
	reveal_text("There's been a kidnapping at 99 Shady Lane. Please come immediately. We will fill you in on everything we know when you arrive.")
	dialogue.visible = true
	await get_tree().create_timer(5).timeout
	optiona.visible = true
	optionb.visible = true

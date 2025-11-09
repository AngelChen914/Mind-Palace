extends Sprite2D

@onready var dialogue = $TextBox
@onready var dadconvo = $DadConvo
@onready var neighborconvo = $NeighborConvo
@onready var exploreconvo = $ExploreOption
@onready var copconvoleft = $CopConvoLeft
@onready var copconvomiddle = $CopConvoMiddle
@onready var dad = $dad
@onready var neighbor = $neighbor
@onready var cop = $cop
@onready var exploreyard = $ExploreYard
@onready var explorehouse = $ExploreHouse

var full_text: =""
var typing_speed: =0.02
var is_typing: =false
var clickable = true

func _ready():
	dadconvo.pressed.connect(_dadconvo_pressed)
	neighborconvo.pressed.connect(_neighborconvo_pressed)
	exploreconvo.pressed.connect(_exploremore_pressed)
	exploreyard.pressed.connect(_exploreyard_pressed)
	explorehouse.pressed.connect(_explorehouse_pressed)
	copconvoleft.pressed.connect(on_button_pressed)
	copconvomiddle.pressed.connect(on_button_pressed)
	
func _dadconvo_pressed():
	dad.visible=true
	cop.visible=false
	neighborconvo.visible=false
	copconvomiddle.visible=false
	dadconvo.visible=false
	exploreconvo.visible=false
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "I don't know what happened. I was at work when I suddenly received a call that my wife passed away and my son is missing. Please find out who did this and find my son."
	reveal_text(full_text)
	await get_tree().create_timer(7).timeout
	exploreconvo.visible=true
	neighborconvo.visible=true
	copconvoleft.visible=true
	
func _neighborconvo_pressed():
	neighbor.visible=true
	cop.visible=false
	copconvoleft.visible=false
	neighborconvo.visible=false
	dadconvo.visible=false
	dad.visible=false
	exploreconvo.visible=false
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "I'm not sure what happened to her. I heard a loud crash around 6pm and I was concerned so I went to check up on her. When I got to their front door, it was open. I called out multiple times before going in and I saw her bleeding out in the kitchen. I'm just a really concerned neighbor."
	reveal_text(full_text)
	await get_tree().create_timer(12).timeout
	exploreconvo.visible=true
	dadconvo.visible=true
	copconvomiddle.visible=true
	

	
func _exploremore_pressed():
	neighborconvo.visible=false
	dadconvo.visible=false
	exploreconvo.visible=false
	dad.visible=false
	neighbor.visible=false
	cop.visible=false
	copconvoleft.visible=false
	copconvomiddle.visible=false
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "Where would you like to explore?"
	reveal_text(full_text)
	await get_tree().create_timer(3).timeout
	exploreyard.visible=true
	explorehouse.visible=true

func _exploreyard_pressed():
	get_tree().change_scene_to_file("res://Scenes/scene_4.tscn")
	
func _explorehouse_pressed():
	get_tree().change_scene_to_file("res://Scenes/scene_3.tscn")
	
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
			if clickable:
				clickable = false
				on_button_pressed()

func on_button_pressed():
	dad.visible=false
	neighbor.visible=false
	cop.visible=true
	dadconvo.visible=false
	neighborconvo.visible=false
	exploreconvo.visible=false
	copconvoleft.visible=false
	copconvomiddle.visible=false
	$DialogueBox.visible = true
	if is_typing:
		dialogue.text = "Glad to see you detective. The neighbor, Chris Smith, called us around 6 pm, saying he found the victim, Mary Ford, deceased in her kitchen. Her husband, Paul Ford, is alive and was at work when the tragedy occurred. We suspect she has been murdered and we still do not know the whereabouts of her son."
		is_typing = false
		dadconvo.visible = true
		neighborconvo.visible = true
		exploreconvo.visible = true
		return
	reveal_text("Glad to see you detective. The neighbor, Chris Smith, called us around 6 pm, saying he found the victim, Mary Ford, deceased in her kitchen. Her husband, Paul Ford, is alive and was at work when the tragedy occurred. We suspect she has been murdered and we still do not know the whereabouts of her son.")
	dialogue.visible = true
	await get_tree().create_timer(10).timeout
	dadconvo.visible = true
	neighborconvo.visible = true
	exploreconvo.visible = true

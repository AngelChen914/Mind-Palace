extends CharacterBody2D

@onready var dialogue = $TextBox
@onready var dadconvo = $DadConvo
@onready var neighborconvo = $NeighborConvo
@onready var exploreconvo = $ExploreOption
@onready var dad = $dad
@onready var neighbor = $neighbor
@onready var cop = $cop

var full_text: =""
var typing_speed: =0.02
var is_typing: =false
var clickable = true

func _ready():
	if Input.is_action_just_pressed("Toggle visiblity"):
		cop.visible = false
	#cop.pressed.connect(_copconvo_pressed)
	#dadconvo.pressed.connect(_dadconvo_pressed)
	#neighborconvo.pressed.connect(_neighborconvo_pressed)
	#exploreconvo.pressed.connect(_exploremore_pressed)
	
func _dadconvo_pressed():
	visible=false
	$DialogueBox.visible = true
	dad.visible=true
	dialogue.visible=true
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "You go to the given address immediately."
	reveal_text(full_text)
	
func _neighborconvo_pressed():
	neighborconvo.visible=false
	dadconvo.visible=false
	exploreconvo.visible=false
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "You go to the given address immediately."
	reveal_text(full_text)
	
func _exploremore_pressed():
	neighborconvo.visible=false
	dadconvo.visible=false
	exploreconvo.visible=false
	
func reveal_text(text_to_show):
	is_typing = true
	dialogue.text = ""
	
	for i in text_to_show.length():
		dialogue.text += text_to_show[i]
		await get_tree().create_timer(typing_speed).timeout
		
		if not is_typing:
			return
			
	is_typing = false

func _copconvo_pressed():
	print("buttonclicked")

func on_button_pressed():
	$DialogueBox.visible = true
	if is_typing:
		dialogue.text = "Glad to see you detective. The neighbor called us around 6 pm, saying they found the victim's mother deceased 
		in her kitchen. We suspect she has been murdered and we still do not know the whereabouts of her son."
		is_typing = false
		dadconvo.visible = true
		neighborconvo.visible = true
		exploreconvo.visible = true
		return
	reveal_text("Glad to see you detective. The neighbor called us around 6 pm, saying they found the victim's mother deceased 
in her kitchen. We suspect she has been murdered and we still do not know the whereabouts of her son.")
	dialogue.visible = true
	await get_tree().create_timer(7).timeout
	dadconvo.visible = true
	neighborconvo.visible = true
	exploreconvo.visible = true

extends Sprite2D

@onready var dialogue = $TextBox
@onready var tag = $dogTag
@onready var shoe = $shoe
@onready var files = $files
@onready var knife = $knife
@onready var cipher = $letters
@onready var cipher6 = $sixChg
@onready var cipher12 = $twelveChg
@onready var cipher19 = $nineteenChg
@onready var cipherText = $lettersChg
@onready var exitCipher = $exit
@onready var optiontext = $OptionsTextBox
@onready var paul = $Paul
@onready var chris = $Chris
@onready var walter = $Walter
@onready var arrestPaul = $arrestPaul
@onready var arrestChris = $arrestChris
@onready var arrestWalter = $arrestWalter
@onready var leave = $leave
@onready var house = $house
@onready var yard = $yard
@onready var nextAction = $next
@onready var restart = $restart

var full_text: =""

var typing_speed: =0.02
var is_typing: =false
var clickable = true

	
func _ready():
	tag.pressed.connect(_tag_pressed)
	shoe.pressed.connect(_shoe_pressed)
	knife.pressed.connect(_knife_pressed)
	cipher.pressed.connect(_cipher_pressed)
	cipher6.pressed.connect(pick_cipher6)
	cipher12.pressed.connect(pick_cipher12)
	cipher19.pressed.connect(pick_cipher19)
	exitCipher.pressed.connect(remove_decoder)
	files.pressed.connect(_files_pressed)
	leave.pressed.connect(_leave_pressed)
	house.pressed.connect(_house_pressed)
	yard.pressed.connect(_yard_pressed)
	arrestPaul.pressed.connect(arrest_paul)
	arrestChris.pressed.connect(arrest_chris)
	arrestWalter.pressed.connect(arrest_walter)
	nextAction.pressed.connect(find)
	restart.pressed.connect(restart_game)
	
func _tag_pressed():
	optiontext.visible=false
	$OptionsDialogueBox.visible=false
	full_text=""
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "You call the number found on the dog tag."
	reveal_text(full_text)
	Scene1.dogTag=true
	await get_tree().create_timer(2).timeout
	optiontext.visible=true
	$OptionsDialogueBox.visible=true
	full_text = "The dog owner, Walter McLean, tells you that he passed by the house when walking his dog in the evening around 5:30pm. He mentioned seeing a man wearing dark clothing standing at the door. He can't remember anything else."
	reveal_option_text(full_text)

func _shoe_pressed():
	optiontext.visible=false
	$OptionsDialogueBox.visible=false
	full_text=""
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "You process the shoe for any fingerprints or DNA."
	reveal_text(full_text)
	await get_tree().create_timer(2).timeout
	optiontext.visible=true
	$OptionsDialogueBox.visible=true
	full_text = "The shoe is analyzed and fingerprints appeared on the shoe. The fingerprints are not found in the database, but the fingerprint analysis reveals that it most likely belongs to a middle-aged male."
	reveal_option_text(full_text)
	
func _files_pressed():
	optiontext.text = ""
	paul.visible = false
	arrestPaul.visible = false
	chris.visible = false
	arrestChris.visible = false
	walter.visible = false
	arrestWalter.visible = false
	$OptionsDialogueBox.visible=false
	full_text=""
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "You check the suspect files."
	reveal_text(full_text)
	await get_tree().create_timer(2).timeout
	paul.visible = true
	arrestPaul.visible = true
	chris.visible = true
	arrestChris.visible = true
	if (Scene1.dogTagGotten):
		walter.visible = true
		arrestWalter.visible = true
	$OptionsDialogueBox.visible=true
	#if(Scene1.dogTag):
		#full_text = "The suspect list is: Paul Ford, Walter McLean, Chris Smith."
		#reveal_option_text(full_text)
	#if(!Scene1.dogTag):
		#full_text = "The suspect list is: Paul Ford and Chris Smith."
		#reveal_option_text(full_text)
	
func _knife_pressed():
	optiontext.visible=false
	$OptionsDialogueBox.visible=false
	full_text=""
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "You process the knife for any fingerprints or DNA."
	reveal_text(full_text)
	await get_tree().create_timer(2).timeout
	optiontext.visible=true
	$OptionsDialogueBox.visible=true
	full_text = "The blood on the knife is analyzed and fingerprints also appeared on the knife. The fingerprints are not found in the database, but the fingerprint analysis reveals that it most likely belongs to a middle-aged male. The blood is confirmed to be the victim's DNA."
	reveal_option_text(full_text)

func _cipher_pressed():
	paul.visible=false
	chris.visible=false
	walter.visible=false
	arrestChris.visible=false
	arrestPaul.visible=false
	arrestWalter.visible=false
	files.visible = false
	optiontext.visible = false
	cipherText.visible=false
	$OptionsDialogueBox.visible=false
	full_text=""
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "You open a Cipher Decoder."
	reveal_text(full_text)
	await get_tree().create_timer(2).timeout
	cipherText.visible = true
	$OptionsDialogueBox.visible=true
	cipher6.visible = true
	cipher12.visible = true
	cipher19.visible = true
	exitCipher.visible = true

func pick_cipher6():
	reveal_cipher_text(" CS")

func pick_cipher12():
	reveal_cipher_text(" WM")

func pick_cipher19():
	reveal_cipher_text(" PF")
	
func remove_decoder():
	cipherText.visible = false
	$OptionsDialogueBox.visible=false
	cipher6.visible = false
	cipher12.visible = false
	cipher19.visible = false
	exitCipher.visible = false
	files.visible = true

func reveal_text(text_to_show):
	is_typing = true
	dialogue.text = ""
	
	for i in text_to_show.length():
		dialogue.text += text_to_show[i]
		await get_tree().create_timer(typing_speed).timeout
		
		if not is_typing:
			return
			
	is_typing = false
	
func reveal_cipher_text(text_to_show):
	is_typing = true
	cipherText.text = "IY ->"
	
	for i in text_to_show.length():
		cipherText.text += text_to_show[i]
		await get_tree().create_timer(typing_speed).timeout
		
		if not is_typing:
			return
			
	is_typing = false
	
func reveal_option_text(text_to_show):
	is_typing = true
	optiontext.text = ""
	
	for i in text_to_show.length():
		optiontext.text += text_to_show[i]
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
	$DialogueBox.visible=true
	dialogue.visible=true
	leave.visible=true
	files.visible=true
	if(Scene1.shoeGotten):
		shoe.visible=true
	if(Scene1.knifeGotten):
		knife.visible=true
	if(Scene1.dogTagGotten):
		tag.visible=true
	if (Scene1.initialsGotten):
		cipher.visible = true
		
func _leave_pressed():
	house.visible=false
	yard.visible=false
	optiontext.visible=false
	$OptionsDialogueBox.visible=false
	shoe.visible=false
	knife.visible=false
	tag.visible=false
	cipher.visible=false
	remove_decoder()
	files.visible=false
	paul.visible=false
	chris.visible=false
	walter.visible=false
	arrestChris.visible=false
	arrestPaul.visible=false
	arrestWalter.visible=false
	optiontext.text = ""
	full_text=""
	if is_typing:
		dialogue.text = full_text
		is_typing = false
		return
		
	full_text = "Where do you want to go?"
	reveal_text(full_text)
	await get_tree().create_timer(2).timeout
	optiontext.visible=true
	$OptionsDialogueBox.visible=true
	house.visible=true
	yard.visible=true
	
func _house_pressed():
	get_tree().change_scene_to_file("res://Scenes/scene_3.tscn")
	
func _yard_pressed():
	get_tree().change_scene_to_file("res://Scenes/scene_4.tscn")

func arrest_paul():
	optiontext.text = ""
	arrestPaul.visible = false
	arrestChris.visible = false
	arrestWalter.visible = false
	paul.visible = false
	chris.visible = false
	walter.visible = false
	
	var evidence = 0
	if (Scene1.shoeGotten):
		evidence += 1
	if (Scene1.knifeGotten):
		evidence += 1
	if (Scene1.dogTagGotten):
		evidence += 1
	if (Scene1.initialsGotten):
		evidence += 1
	
	if (evidence < 3):
		optiontext.visible = true
		reveal_option_text("You lack sufficient evidence to make an arrest.")
	else:
		knife.visible = false
		shoe.visible = false
		tag.visible = false
		files.visible = false
		knife.visible = false
		leave.visible = false
		optiontext.visible = true
		cipher.visible=false
		reveal_option_text("You've arrested the wrong person. The actual criminal is Chris Smith, and, unfortunately, the victim already passed when you finally found them.")
		restart.visible = true

func arrest_chris():
	optiontext.text = ""
	arrestPaul.visible = false
	arrestChris.visible = false
	arrestWalter.visible = false
	paul.visible = false
	chris.visible = false
	walter.visible = false
	
	var evidence = 0
	if (Scene1.shoeGotten):
		evidence += 1
	if (Scene1.knifeGotten):
		evidence += 1
	if (Scene1.dogTagGotten):
		evidence += 1
	if (Scene1.initialsGotten):
		evidence += 1
	
	if (evidence < 3):
		optiontext.visible = true
		reveal_option_text("You lack sufficient evidence to make an arrest.")
	else:
		knife.visible = false
		shoe.visible = false
		tag.visible = false
		files.visible = false
		knife.visible = false
		leave.visible = false
		optiontext.visible = true
		cipher.visible=false
		reveal_option_text("You've arrested the right person. Go find the victim.")
		nextAction.visible = true

func arrest_walter():
	optiontext.text = ""
	arrestPaul.visible = false
	arrestChris.visible = false
	arrestWalter.visible = false
	paul.visible = false
	chris.visible = false
	walter.visible = false
	
	var evidence = 0
	if (Scene1.shoeGotten):
		evidence += 1
	if (Scene1.knifeGotten):
		evidence += 1
	if (Scene1.dogTagGotten):
		evidence += 1
	if (Scene1.initialsGotten):
		evidence += 1
	
	if (evidence < 3):
		optiontext.visible = true
		reveal_option_text("You lack sufficient evidence to make an arrest.")
	else:
		knife.visible = false
		shoe.visible = false
		tag.visible = false
		files.visible = false
		knife.visible = false
		leave.visible = false
		optiontext.visible = true
		cipher.visible=false
		
		reveal_option_text("You've arrested the wrong person. The actual criminal is Chris Smith, and, unfortunately, the victim already passed when you finally found them.")
		Scene1.shoeGotten = false
		Scene1.dogTag = false
		Scene1.knifeGotten = false
		Scene1.dogTagGotten = false
		Scene1.initialsGotten = false
		restart.visible = true

func restart_game():
	get_tree().change_scene_to_file("res://Scenes/character_body_2d.tscn")

func find():
	get_tree().change_scene_to_file("res://Scenes/scene_6.tscn")

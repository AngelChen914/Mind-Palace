extends Node2D

@onready var bg = $backgroundbar
@onready var bar = $bar
@onready var pointer = $pointer
@onready var target = $target

const BAR_WIDTH = 708.75
const GREEN_WIDTH = 48.75
const POINTER_WIDTH = 13.75
var pointer_speed = 300.0
var direction =  1
var startGame = false

func _ready():
	set_process(false)
	target.position.x = 220.0
	pointer.position.x = bar.position.x

func _input(event):
	if event.is_action_pressed("ui_accept"):
		check_hit()

func check_hit():
	var green_start = target.global_position.x
	var green_end = green_start + GREEN_WIDTH
	
	var pointer_left = pointer.global_position.x
	var pointer_right = pointer_left + POINTER_WIDTH
	
	if (pointer_right >= green_start) and (pointer_left <= green_end):
		Scene1.successful_hits += 1
		reset_target()
	else:
		pointer_speed *= 1.05

func reset_target():
	var bar_left = bar.global_position.x
	var bar_right = bar_left + BAR_WIDTH
	
	var new_x = randi() % int(bar_right - bar_left - 1.5 * GREEN_WIDTH) + bar_left
	
	target.position.x = new_x

func _process(delta):
	if (Scene1.successful_hits == 10):
		bg.visible = false
		bar.visible = false
		target.visible = false
		pointer.visible = false
		set_process(false)

	move_pointer(delta)

func move_pointer(delta):
	pointer.position.x += pointer_speed * direction * delta
	
	if pointer.position.x < bar.position.x:
		direction = 1
		pointer.position.x = bar.position.x
	elif pointer.position.x > (bar.position.x + BAR_WIDTH - POINTER_WIDTH):
		direction = -1
		pointer.position.x = bar.position.x + BAR_WIDTH - POINTER_WIDTH

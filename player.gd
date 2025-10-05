extends CharacterBody2D

var speed = 100
var move_input: Vector2
var timer = 0
var dash_cooldown = -60
# Finaly works, remeber to connect to the node in future
func _physics_process(_delta):
	if Input.is_action_just_pressed("Dash"):
		if timer == dash_cooldown:
			timer = 30
			speed = 200
	move_input = Input.get_vector("Left", "Right", "Up", "Down") # Vector 2 is a var. type that takes 2 numbers and puts in a format similar to x,y cordinates, vector 3 is the same, but with x,y,z
	
	velocity = move_input * speed
	
	move_and_slide()
	
	if timer != dash_cooldown:
		timer -= 1
	
	if timer <= 0:
		speed = 100
		

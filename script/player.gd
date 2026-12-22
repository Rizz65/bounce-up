extends CharacterBody2D


const SPEED = 450
const JUMP_VELOCITY = -750
var is_diving : bool = false
var is_bouncing: bool = false
const bounce_velocity = 800
const hard_bounce_velocity = 1300
var highest_point

func _ready():
	highest_point = global_position.y



func _physics_process(delta):
	camera_limit()
	
	
	#gravity and bounces
	if is_bouncing == false:
		#gravity
		if not is_on_floor():
			if is_diving == true:
				velocity.y = 1250 
			velocity.y += 2000 * delta
	#code to make the character bounce
	else:
		#more bounce when diving down
		if is_diving :
			velocity.y -= hard_bounce_velocity
			is_diving = false
		#normal bounce 
		else:
			velocity.y -= bounce_velocity
		is_bouncing = false

	#input for diving
	if Input.is_action_just_pressed("dive"):
		is_diving = true



	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		is_diving = false
		velocity.y = JUMP_VELOCITY


	# Get the input direction and handle the movement/deceleration.
	var direction = Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func bounce():
	is_bouncing = true


func camera_limit():
	#make the camera only move up and not down
	Global.score = highest_point / -20
	if global_position.y < highest_point:
		highest_point = global_position.y
	$Camera2D.limit_bottom = highest_point + 600
	#move the kill area
	$"kill area".global_position.y = $Camera2D.limit_bottom - 420


func _on_kill_area_body_entered(body):
	body.queue_free()

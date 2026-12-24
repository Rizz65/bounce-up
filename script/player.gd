extends CharacterBody2D


const SPEED = 500
const JUMP_VELOCITY = -1000
var is_diving : bool = false
var is_bouncing: bool = false
var bounce_velocity : int
var hard_bounce_velocity : int
var highest_point
var mult : float



func _ready():
	highest_point = global_position.y



func _physics_process(delta):
	
	#update score and move the lower kill area under the camera
	count_score()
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
		#the velocity for the bounce is provided by the platform
		#higher bounce when diving down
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
	#check if the player have the doublejump power up
	elif Input.is_action_just_pressed("jump") and Global.current_power_up == "double":
		velocity.y = JUMP_VELOCITY - 150
		Global.current_power_up = ""


	# Get the input direction and handle the movement/deceleration.
	var direction = Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()



#every platform could give the player diffrent velocity
func bounce(v_normal:int,v_hard:int):
	bounce_velocity = v_normal
	hard_bounce_velocity = v_hard
	is_bouncing = true

func camera_limit():
	#make the camera only move up and not down
	if global_position.y < highest_point:
		highest_point = global_position.y
	$Camera2D.limit_bottom = highest_point + 545
	#move the kill area
	$"kill area".global_position.y = $Camera2D.limit_bottom - 420

func count_score():
	#turn the combo into mult
	if Global.combo_count == 0:
		mult = 1
	else:
		mult = Global.combo_count * 0.3333
	
	#multiply the distance gained with mult
	if global_position.y < highest_point:
		var distance = global_position.y - highest_point
		Global.score += (distance / -100) * mult

func _on_kill_area_body_entered(body):
	body.queue_free()

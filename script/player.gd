extends CharacterBody2D

#speed n velocity
const SPEED = 500
const JUMP_VELOCITY = -1000
var bounce_velocity : int
var hard_bounce_velocity : int
#idk what to call these
var highest_point
var mult : float
var bubble_duration : float = 4.0
#margin between the highest point to the kill area
const kill_area_y : float = 350
#margin between highest point and camera's bottom limit
const camera_bottom:float = 675
#bools
var is_diving : bool = false
var is_bouncing: bool = false
var using_bubble: bool = false





func _ready():
	highest_point = global_position.y



func _physics_process(delta):
	
	#update score and move the lower kill area under the camera
	count_score()
	camera_limit()
	
	#override y processing if using bubble power up
	if not using_bubble:
		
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
	
	#when plaayer using bubble
	elif using_bubble == true:
		#make player go up,and delete the player's collision
		velocity.y = -2000
		collision_mask = 0
		collision_layer = 0
		set_collision_layer_value(5,true)
		set_collision_mask_value(5,true)
		#if pressing jump(space),while power up still active turn it off,give back collision,and reset bubble sprite
		if Input.is_action_just_pressed("jump"):
			using_bubble = false
			set_collision_layer_value(1,true)
			set_collision_layer_value(2,true)
			set_collision_mask_value(1,true)
			$"bubble sprite".visible = false
			$"bubble sprite/AnimationPlayer".stop()
	



	#input for diving
	if Input.is_action_just_pressed("dive"):
		is_diving = true



	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		is_diving = false
		velocity.y = JUMP_VELOCITY
	#check if the player have power up,and use that power up
	elif Input.is_action_just_pressed("jump") and Global.current_power_up == "double":
		double_jump()
	elif Input.is_action_just_pressed("jump") and Global.current_power_up == "bubble":
		use_bubble()


	# Get the input direction and handle the movement/deceleration.
	var direction = Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		
		#flip sprite
		if direction < 0:
			$"player sprite".flip_h = true
		else:
			$"player sprite".flip_h = false
	
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


#power up functions
func double_jump():
	is_diving = false
	velocity.y = JUMP_VELOCITY - 150
	Global.current_power_up = ""

func use_bubble():
	
	using_bubble = true
	#make bubble sprite visible,start the power up timer
	$"bubble sprite".visible = true
	$"power up timer".wait_time = bubble_duration
	$"power up timer".start()
	#reset power up
	Global.current_power_up = ""
	#wait to play bubble fading effect
	await get_tree().create_timer(bubble_duration - 1.5).timeout
	$"bubble sprite/AnimationPlayer".play("fade")




#every platform could give the player diffrent velocity
func bounce(v_normal:int,v_hard:int):
	bounce_velocity = v_normal
	hard_bounce_velocity = v_hard
	
	$"player sprite".play("bounce")
	is_bouncing = true

#make the camera only move up and not down,and move the kill area up
func camera_limit():
	if global_position.y < highest_point:
		highest_point = global_position.y
	$Camera2D.limit_bottom = highest_point + camera_bottom
	#move the kill area
	$"kill area".global_position.y = $Camera2D.limit_bottom - kill_area_y

#process score and mult
func count_score():
	#turn the combo into mult
	if Global.combo_count == 0:
		mult = 1
	else:
		mult = Global.combo_count * 0.25
	
	#multiply the distance gained with mult
	if global_position.y < highest_point:
		var distance = global_position.y - highest_point
		Global.score += (distance / -100) * mult

#signals
func _on_kill_area_body_entered(body):
	body.queue_free()

func _on_power_up_timer_timeout():
	
	using_bubble = false
	#make the bubble sprite invisible,stop the fading animation,and return player's collision
	$"bubble sprite".visible = false
	$"bubble sprite/AnimationPlayer".stop()
	set_collision_layer_value(1,true)
	set_collision_layer_value(2,true)
	set_collision_mask_value(1,true)

extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -750
var is_diving : bool = false
var is_bouncing: bool = false


func _physics_process(delta):
	# Add the gravity.
	
	
	if is_bouncing == false:
		if not is_on_floor():
			if is_diving == true:
				velocity.y = 1250 
			velocity.y += 2000 * delta
	else:
		if is_diving :
			velocity.y -= 1000
			is_diving = false
		else:
			velocity.y -= 500
		is_bouncing = false


	if Input.is_action_just_pressed("dive"):
		is_diving = true



	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		is_diving = false
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func bounce():
	is_bouncing = true

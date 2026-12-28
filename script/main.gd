extends Node2D


#preload all of the platform
@onready var bounce = preload("res://scene/platforms/bounce.tscn")
@onready var explode = preload("res://scene/platforms/explode.tscn")
@onready var troll = preload("res://scene/platforms/troll.tscn")

#preload the power ups
@onready var double_j = preload("res://scene/power ups/double_jump.tscn")
@onready var bubble = preload("res://scene/power ups/bubble.tscn")

#preload menu
@export var respawn_scene = "res://scene/UI/respawn_menu.tscn"



var spawn_height = -350
var spawn_margin = -370
#get the last platform's x to spawn a new one near it 
var last_x : float = -300

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	#run when the player died
	if $player == null:
		get_tree().change_scene_to_file(respawn_scene)
	
	
	
	#spawn more platform if there is less than 5
	if $platforms.get_child_count() < 5:
		spawn_bounce()


func spawn_bounce():
	#picking which type of platform to spawn
	var platform = randomize_type()
	
	var spawn = platform.instantiate()
	$platforms.add_child(spawn)
	spawn.global_position.y = spawn_height
	
	
	#get x pos
	spawn.global_position.x = randf_range(last_x - 450,last_x + 450)
	while spawn.global_position.x > 1100 or spawn.global_position.x < -1100:
		spawn.global_position.x = randf_range(last_x - 450,last_x + 450)
	last_x = spawn.global_position.x
	spawn_height += spawn_margin
	
	#spawn power up
	if randf() < 0.20:
		var power = randomize_power().instantiate()
		spawn.add_child(power)
		power.global_position.y -= 150



#get randomize platform type
func randomize_type():
	var roll = randf()
	if roll < 0.20:
		return troll
	elif roll < 0.30:
		return explode
	elif roll < 1.0:
		return bounce

#randomize power up
func randomize_power():
	var roll = randf()
	if roll < 0.20:
		return bubble
	else:
		return double_j

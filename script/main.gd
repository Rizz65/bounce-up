extends Node2D

@onready var bounce = preload("res://scene/bounce.tscn")
var spawn_height = -350
var spawn_margin = -350
var last_x : float = -300

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if $platforms.get_child_count() < 5:
		spawn_bounce()


func spawn_bounce():
	var spawn = bounce.instantiate()
	$platforms.add_child(spawn)
	spawn.global_position.y = spawn_height
	
	
	#get x pos
	spawn.global_position.x = randf_range(last_x - 450,last_x + 450)
	while spawn.global_position.x > 860 or spawn.global_position.x < -860:
		spawn.global_position.x = randf_range(last_x - 450,last_x + 450)
	last_x = spawn.global_position.x
	spawn_height += spawn_margin
	

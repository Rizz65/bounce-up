extends StaticBody2D

var local_tag:float
var is_a_troll : bool = false
@onready var troll = preload("res://scene/platforms/troll.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	#check if it is the child of the same scene,if not add a child and that child would be the troll platform
		if not get_parent().is_in_group("is troll") :
			var spawn = troll.instantiate()
			add_child(spawn)
			spawn.is_a_troll = true
			#randomize the spawn x of ths child
			var pos 
			if randf() > 0.5:
				pos = -1
			else:
				pos = 1
			spawn.global_position.x += (pos * 350)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if get_parent().is_in_group("is troll"):
		$AnimatedSprite2D.frame = 2
		collision_layer = 0

func _on_area_2d_body_entered(body):
	
	if is_a_troll :
		global_position = Vector2.ZERO
		queue_free()
	else:
		body.bounce(900,1300)
	
	
	process_combo()



func _on_area_2d_body_exited(body):
	pass # Replace with function body.


func _on_troll_area_body_entered(body):
	if get_parent().is_in_group("is troll"):
		queue_free()

func process_combo():
		#to diffrentiate platform to give combo
	#set golbal combo tag and local combo tag to the same number when body entered
	#and if the body entered and the tag value the same that mean its bouncing on the same platform
	#the Global.combo_tag_sec is a value of the last tag so if you bounce on the same two platform it will reset combo
	if local_tag == Global.combo_tag:
		Global.combo_count = 0
	else:
		if Global.combo_tag_sec == local_tag:
			Global.combo_count = 0
		else:
			Global.combo_tag_sec = Global.combo_tag 
			Global.combo_tag = randf()
			local_tag = Global.combo_tag
			Global.combo_count += 1

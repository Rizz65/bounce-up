extends StaticBody2D

var local_tag:float


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_area_2d_body_entered(body):
	#this platfoem give higer velocity to the player
	body.bounce(1300,2000)
	
	queue_free()
	
	process_combo()



func _on_area_2d_body_exited(body):
	pass # Replace with function body.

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

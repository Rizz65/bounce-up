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
	
	
	#to diffrentiate platform to give combo
	if local_tag == Global.combo_tag:
		Global.combo_count = 0
	else:
		Global.combo_tag = randf()
		local_tag = Global.combo_tag
		Global.combo_count += 1
	queue_free()


func _on_area_2d_body_exited(body):
	pass # Replace with function body.

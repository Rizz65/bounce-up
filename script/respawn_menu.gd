extends Control

var main_scene = "res://scene/main.tscn"


# Called when the node enters the scene tree for the first time.
func _ready():
	$score.text = "SCORE:" + str(int(Global.score))
	if Global.score > Global.high_score:
		Global.high_score = int(Global.score)
	$"high score".text = "HIGH SCORE:" + str(Global.high_score)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_respawn_button_pressed():
	get_tree().change_scene_to_file(main_scene)
	Global.score =0
	Global.combo_count = 0
	Global.current_power_up = ""

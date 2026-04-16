extends Control

func _process(_delta):
	if Input.is_action_just_pressed("ui_accept") or Input.is_key_pressed(KEY_SPACE):
		get_tree().change_scene_to_file("res://Escenas/main.tscn")
	
	if Input.is_key_pressed(KEY_ESCAPE):
		get_tree().quit()

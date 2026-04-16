extends Control

@export var main_game_scene: PackedScene

func _process(_delta):
	
	if Input.is_action_just_pressed("ui_accept") or Input.is_key_pressed(KEY_SPACE):
		start_game()

func start_game():
	if main_game_scene:
		get_tree().change_scene_to_packed(main_game_scene)
	else:
		print("Error: No has asignado la escena del juego en el Inspector")

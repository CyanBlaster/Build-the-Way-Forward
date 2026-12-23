extends Area2D




func _on_body_entered(body: Node2D) -> void:
	if(body.name == ("Player")):
		global.level += 1
		if(global.level == 1):
			get_tree().change_scene_to_file("res://Scenes/level_1.tscn")
		elif(global.level == 2):
			get_tree().change_scene_to_file("res://Scenes/level_2.tscn")
		elif(global.level == 3):
			get_tree().change_scene_to_file("res://Scenes/level_3.tscn")
		elif(global.level == 4):
			get_tree().change_scene_to_file("res://Scenes/level_4.tscn")
		elif(global.level == 5):
			get_tree().change_scene_to_file("res://Scenes/level_5.tscn")
		elif(global.level == 6):
			get_tree().change_scene_to_file("res://Scenes/level_6.tscn")
		elif(global.level == 7):
			get_tree().change_scene_to_file("res://Scenes/level_7.tscn")
		elif(global.level == 8):
			get_tree().change_scene_to_file("res://Scenes/level_8.tscn")
		elif(global.level == 9):
			get_tree().change_scene_to_file("res://Scenes/level_9.tscn")
		elif(global.level == 10):
			get_tree().change_scene_to_file("res://Scenes/level_10.tscn")
		elif(global.level == 11):
			get_tree().change_scene_to_file("res://Scenes/demo_end_screen.tscn")
		else:
			get_tree().change_scene_to_file("res://Scenes/level_0.tscn")

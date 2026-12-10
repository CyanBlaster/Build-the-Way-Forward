extends Area2D




func _on_body_entered(body: Node2D) -> void:
	if(body.name == ("Player")):
		global.level += 1
		if(global.level == 2):
			get_tree().change_scene_to_file("res://Scenes/level_2.tscn")
		elif(global.level == 3):
			get_tree().change_scene_to_file("res://Scenes/level_3.tscn")
		elif(global.level == 4):
			get_tree().change_scene_to_file("res://Scenes/level_4.tscn")
		else:
			get_tree().change_scene_to_file("res://Scenes/level_1.tscn")

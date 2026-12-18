extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass



func _process(_delta: float) -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	if(body.name == "Player"):
		if(global.level == 2):
			get_tree().change_scene_to_file("res://Scenes/level_2.tscn")
		elif(global.level == 3):
			get_tree().change_scene_to_file("res://Scenes/level_3.tscn")
		elif(global.level == 4):
			get_tree().change_scene_to_file("res://Scenes/level_4.tscn")
		elif(global.level == 5):
			get_tree().change_scene_to_file("res://Scenes/level_5.tscn")
		else:
			get_tree().change_scene_to_file("res://Scenes/level_1.tscn")
	if(body.name.begins_with("Sander")):
		queue_free()

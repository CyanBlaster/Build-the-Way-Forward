extends CharacterBody2D
@export var arrowtracker : Label

const SPEED = 300.0
const JUMP_VELOCITY = -500.0


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()

func _process(_delta: float) -> void:
	global.playerX = position.x
	global.playerY = position.y
	
	if(global.arrows <= 0):
		arrowtracker.hide()
	else:
		arrowtracker.show()
	
	if(Input.is_action_just_pressed("reset")):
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

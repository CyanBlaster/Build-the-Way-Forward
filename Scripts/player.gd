extends CharacterBody2D
@export var arrowtracker : Label

const SPEED = 300.0
const JUMP_VELOCITY = -500.0
var arrow = preload("res://Scenes/arrow.tscn")
var reset = false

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
	if(reset):
		reset = false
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
		else:
			get_tree().change_scene_to_file("res://Scenes/level_1.tscn")
	
	
	global.playerX = position.x
	global.playerY = position.y
	arrowtracker.text = "Arrows: " + str(global.arrows)
	
	if(Input.is_action_just_pressed("fire") && global.arrows > 0):
		global.arrows -= 1
		var A = arrow.instantiate()
		A.position.x = position.x
		A.position.y = position.y
		get_tree().current_scene.add_child(A)
	
	if(global.arrows <= 0):
		arrowtracker.hide()
	else:
		arrowtracker.show()
	
	if(Input.is_action_just_pressed("reset")):
		reset = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("enemy")):
		reset = true

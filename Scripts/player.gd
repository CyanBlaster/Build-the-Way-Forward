extends CharacterBody2D
@export var arrowtracker : Label
@export var idle : Sprite2D
@export var moving : Sprite2D
@export var bow_shoot : AudioStreamPlayer
@export var jump : AudioStreamPlayer

const SPEED = 300.0
const JUMP_VELOCITY = -500.0
var arrow = preload("res://Scenes/arrow.tscn")
var reset = false

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		jump.play()
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction: 
		velocity.x = direction * SPEED
		idle.hide()
		moving.show()
		if(direction > 0):
			idle.flip_h = false
			moving.flip_h = false
		elif(direction < 0):
			idle.flip_h = true
			moving.flip_h = true
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		idle.show()
		moving.hide()
		
	move_and_slide()

func _process(_delta: float) -> void:
	if(Input.is_action_just_pressed("skip")):
		global.level += 1
		reset = true
	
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
	
	
	global.playerX = position.x
	global.playerY = position.y
	arrowtracker.text = "Arrows: " + str(global.arrows)
	
	if(Input.is_action_just_pressed("fire") && global.arrows > 0):
		bow_shoot.play()
		global.arrows -= 1
		var A = arrow.instantiate()
		A.position.x = position.x
		A.position.y = position.y
		get_tree().current_scene.add_child(A)
	
	if(global.arrows <= 0):
		arrowtracker.hide()
	else:
		arrowtracker.show()
	
	if(Input.is_action_just_pressed("reset") or position.y > 620):
		reset = true

func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("enemy")):
		reset = true

func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.name.begins_with("lava")):
		reset = true

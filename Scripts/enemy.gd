extends CharacterBody2D


const SPEED = 2000.0
const JUMP_VELOCITY = -400.0
var jump = false

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		jump = true
	if(jump):
		jump = false
		velocity += get_gravity() * delta
		
		
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := global_position.direction_to(Vector2(global.playerX, global.playerY))
	
	velocity.x = direction.x * delta * SPEED
	
	move_and_slide()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.name.begins_with("arrow")):
		queue_free()
	else: 
		jump = true

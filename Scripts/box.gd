extends CharacterBody2D


var dragging = false
var playertouch = false

func _ready() -> void:
	input_pickable = true


func _physics_process(delta: float) -> void:
	if(dragging && !playertouch):
		position = get_global_mouse_position()
	else:
		if not is_on_floor(): 
			velocity += get_gravity() * delta * 0.5
	move_and_slide()



func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if(event.is_action_pressed("click")):
		dragging = true
	elif(event.is_action_released("click")):
		dragging = false


func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("Player")):
		playertouch = true
	print(body.name)
		



func _on_area_2d_body_exited(body: Node2D) -> void:
	if(body.name.begins_with("Player")):
		playertouch = false

extends CharacterBody2D


var dragging = false

func _ready() -> void:
	input_pickable = true


func _physics_process(delta: float) -> void:
	if(dragging):
		position = get_global_mouse_position()
	
	#if not is_on_floor():
		#velocity += get_gravity() * delta * 0.5
	move_and_slide()


#
#func _on_button_button_down() -> void:
	#print("true")
	#dragging = true


#func _on_button_button_up() -> void:
	#print("false")
	#dragging = false
#
#
#func _on_button_pressed() -> void:
	#print("true")
	#dragging = true




func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if(event.is_action_pressed("click")):
		dragging = true
	elif(event.is_action_released("click")):
		dragging = false

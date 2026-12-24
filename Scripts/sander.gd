extends CharacterBody2D


var dragging = false
var timer = 0.1
var timerrunning = false
@export var sand : AudioStreamPlayer

func _ready() -> void:
	input_pickable = true

func _process(delta: float) -> void:
	if(timerrunning):
		timer -= delta
		if(timer <= 0):
			queue_free()

func _physics_process(delta: float) -> void:
	if(dragging):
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
	if(body.name == "spikes"):
		queue_free()


func _on_area_2d_area_entered(area: Area2D) -> void:
	print(area.name)
	if(area.name.begins_with("spikes")):
		sand.play()
		timerrunning = true

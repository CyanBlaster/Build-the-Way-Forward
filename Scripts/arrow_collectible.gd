extends CharacterBody2D





func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.name == "Player"):
		global.arrows += 1
		queue_free()

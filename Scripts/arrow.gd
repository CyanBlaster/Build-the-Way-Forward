extends Area2D

var arrow_speed = 500
var timer_on = false
@export var enemy_damage : AudioStreamPlayer

func _ready() -> void:
	position.x = global.playerX
	position.y = global.playerY

func _process(delta: float) -> void:
	position.x += delta * arrow_speed
	if(timer_on):
		hide()
		await enemy_damage.finished
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("enemy")):
		timer_on = true
		enemy_damage.play()
		

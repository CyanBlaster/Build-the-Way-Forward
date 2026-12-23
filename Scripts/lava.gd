extends Area2D
@export var animation_player : AnimationPlayer


func _process(_delta: float) -> void:
	animation_player.play("flow")
	await animation_player.animation_finished

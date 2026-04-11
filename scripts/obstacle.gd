extends CharacterBody2D

var speed := -500.0

func _physics_process(delta: float) -> void:
	velocity.x = speed
	move_and_slide()
	
	if global_position.x < -200.0:
		queue_free()

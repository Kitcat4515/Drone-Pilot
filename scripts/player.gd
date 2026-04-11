extends CharacterBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var hover := false
var speed = 500
var gravity = 900


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	# Turns on/off drone hovering
	if Input.is_action_just_pressed("hover"):
		hover = !hover
		if hover:
			velocity.y = 0.0
			fly()
		else:
			stop_fly()
	
	# Apply gravity when NOT hovering
	if !hover:
		velocity.y += gravity * delta
	
	# Handle direction
	if hover:
		if Input.is_action_pressed("up"):
			velocity.y = -speed
			rotation_degrees = 0.0
		elif Input.is_action_pressed("down"):
			velocity.y = speed
			rotation_degrees = 0.0
		elif Input.is_action_pressed("left"):
			velocity.x = -speed
			rotation_degrees = 345.0
		elif Input.is_action_pressed("right"):
			velocity.x = speed
			rotation_degrees = 15.0
		else:
			velocity.x = 0.0
			velocity.y = 0.0
			rotation_degrees = 0.0
	
	move_and_slide()
	
	
func stop_fly() -> void:
	animation_player.play("idle")

func fly() -> void:
	animation_player.play("fly")
	

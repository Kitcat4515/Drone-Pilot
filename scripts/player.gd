extends CharacterBody2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var drone_sound: AudioStreamPlayer2D = $DroneSound

var hover := false
var speed = 500
var gravity = 900

var max_power = 100.0
var power = 100.0

var drain_rate = 7.0
var recharge_rate = 100.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	# Turns on/off drone hovering
	if Input.is_action_just_pressed("hover") and power > 0:
		hover = !hover
		if hover:
			velocity.y = 0.0
			fly()
		else:
			stop_fly()
	
	# Apply gravity when NOT hovering
	if !hover:
		velocity.y += gravity * delta
	
	# Apply power drain
	if hover:
		power -= drain_rate * delta
		
		if power <= 0:
			power = 0
			hover = false
			stop_fly()
			rotation_degrees = 0.
			
	# Apply sound
	if hover:
		drone_sound.play()
	else:
		drone_sound.stop()
	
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
	

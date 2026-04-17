extends Node2D

@export var obstacle_scene: PackedScene
@onready var obstacles: Node = $Obstacles


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	generate_obstacles()


func generate_obstacles():
	# Clear old ones
	for child in obstacles.get_children():
		child.queue_free()

	var num_obstacles = 25
	var spacing = 200
	var start_x = 1000

	var screen_height = get_viewport_rect().size.y

	for i in range(num_obstacles):
		var obstacle = obstacle_scene.instantiate()
		
		var x = start_x + i * spacing
		
		# Random gap position
		var y = 0
		if i % 2 == 0:
			y = randf_range(-150, 0)
		else:
			y = randf_range(600, 700)
		
		obstacle.position.x = x
		obstacle.position.y = y
		
		obstacles.add_child(obstacle)

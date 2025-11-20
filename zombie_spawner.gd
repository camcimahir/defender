extends Node2D

# === Config variables ===
var zombie_scene: PackedScene    
var spawn_area: Rect2               
var initial_spawn_delay := 3.0  # Time between first zombies /// we can adjust these 3 variables for spawn speed
var min_spawn_delay := 0.5 # Minimum time between spawns
var spawn_decay_rate := 0.95  # Spawn delay decreases each spawn

var current_delay := 3.0         

func _ready():
	randomize()
	zombie_scene = load("res://scenes/zombie.tscn") 
	# Define the playable area /// I did this manually there might be a better way to do it. the zombies spawn at the line
	spawn_area = Rect2(-1024, -600, 2048, 1200)

	current_delay = initial_spawn_delay
	spawn_zombie_loop()


func spawn_zombie_loop() -> void:
	while true:
		spawn_zombie()
		await get_tree().create_timer(current_delay).timeout
		current_delay = max(min_spawn_delay, current_delay * spawn_decay_rate) #decrease delay

func spawn_zombie() -> void:
	if zombie_scene == null:
		print("Error: zombie_scene not loaded")
		return

	var zombie = zombie_scene.instantiate()

	# Pick a random side: 0=top, 1=bottom, 2=left, 3=right
	var side = randi() % 4
	var pos: Vector2
	# here it spanws at the line on one of the random sides
	match side:
		0: # Top
			pos = Vector2(randf_range(spawn_area.position.x, spawn_area.position.x + spawn_area.size.x),
						  spawn_area.position.y)
		1: # Bottom
			pos = Vector2(randf_range(spawn_area.position.x, spawn_area.position.x + spawn_area.size.x),
						  spawn_area.position.y + spawn_area.size.y)
		2: # Left
			pos = Vector2(spawn_area.position.x,
						  randf_range(spawn_area.position.y, spawn_area.position.y + spawn_area.size.y))
		3: # Right
			pos = Vector2(spawn_area.position.x + spawn_area.size.x,
						  randf_range(spawn_area.position.y, spawn_area.position.y + spawn_area.size.y))

	zombie.position = pos

	# Add zombie to the current scene
	get_tree().get_current_scene().add_child(zombie)
	
func _draw(): # this was for testing we can remove
	draw_rect(Rect2(spawn_area.position, spawn_area.size), Color(1, 0, 0, 0.3), false, 6)

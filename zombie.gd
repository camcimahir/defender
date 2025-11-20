extends CharacterBody2D

@export var move_speed := 120.0 #we should adjust these values
@export var player_chase_distance := 200.0 

@onready var grid := get_tree().get_current_scene().get_node_or_null("Grid")
@onready var restaurant := get_tree().get_current_scene().get_node_or_null("Restaurant")
@onready var player := get_tree().get_current_scene().get_node_or_null("Player")

func _ready():
	#used these for testing we can remove them
	if player == null:
		print("[Zombie] WARNING: Player node not found in current scene.")
	if restaurant == null:
		print("[Zombie] WARNING: Restaurant node not found in current scene.")
	if grid == null:
		print("[Zombie] INFO: Grid not found.")

func _physics_process(_delta):
	if player == null or restaurant == null:
		return

	# zombie chooses target 
	var distance_to_player = global_position.distance_to(player.global_position)
	var target_pos: Vector2 = player.global_position if distance_to_player <= player_chase_distance else restaurant.global_position
	
	# this is the vector that points from zombie to the target
	var to_target  = target_pos - global_position
	
	#when we reach the target I make the zombies stop but its kind of buggy.
	if to_target .length_squared() < 0.001:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	var direction = to_target .normalized()
	velocity = direction * move_speed
	move_and_slide()

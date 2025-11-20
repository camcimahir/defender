extends CharacterBody2D

@export var move_speed := 90.0

@onready var agent := $NavAgent
var target: Node2D = null

func _ready():
	# Find the player in the scene
	target = get_tree().get_current_scene().get_node("Player")
	if target:
		agent.target_position = target.global_position

func _physics_process(_delta):
	if not target:
		return

	# Update the target position each frame
	agent.target_position = target.global_position

	# Check if the agent has a valid next path point
	if agent.is_navigation_finished():
		velocity = Vector2.ZERO
		return

	var next_pos = agent.get_next_path_position()
	var direction = (next_pos - global_position).normalized()

	velocity = direction * move_speed
	move_and_slide()

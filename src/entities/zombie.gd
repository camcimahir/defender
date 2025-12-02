class_name Zombie extends CharacterBody2D

@export var move_speed := 120.0 #we should adjust these values
@export var player_chase_distance := 300.0 

@onready var grid: Grid = Game.get_grid()
@onready var restaurant: StaticBody2D = Game.get_restaurant()
@onready var player: Player = Game.get_player()
@onready var sprite := $Sprite2D
@onready var playerHurtSound := $deathSound
var knockback: Vector2 = Vector2.ZERO
var knockback_timer: float = 0.0

var move_speed_multiplier: float = 1.0
var is_stunned: float = false

func _ready():
	#used these for testing we can remove them
	if player == null:
		print("[Zombie] WARNING: Player node not found in current scene.")
	if restaurant == null:
		print("[Zombie] WARNING: Restaurant node not found in current scene.")
	if grid == null:
		print("[Zombie] INFO: Grid not found.")


func _physics_process(delta):
	if player == null or restaurant == null:
		return

	# zombie chooses target 
	var distance_to_player = global_position.distance_to(player.global_position)
	var target_pos: Vector2 = player.global_position if distance_to_player <= player_chase_distance else restaurant.global_position
	
	# this is the vector that points from zombie to the target
	var to_target  = target_pos - global_position
	
	var direction = to_target.normalized()
	velocity = direction * (move_speed * move_speed_multiplier)
	sprite.rotation = direction.angle() - PI / 2
	move_and_slide()
	
	#when we reach the target I make the zombies stop but its kind of buggy.
	var collision = move_and_collide(velocity * delta)
	if collision:
		var object_hit = collision.get_collider()
		if object_hit.is_in_group("player"):
			#print("I collided with ", object_hit.name)
			playerHurtSound.play()
	
	if knockback_timer > 0.0:
		velocity = knockback
		knockback_timer -= delta
		if knockback_timer <= 0.0:
			knockback = Vector2.ZERO
		move_and_slide()


# Change this function to change what happens when the zombie dies
# If you want to make the zombie not insta-die, you'll have to change this too
func kill():
	queue_free()
	
func apply_knockback(direction: Vector2, force: float, knockback_duration: float) -> void:
	print("applying knockback")
	knockback = direction * force
	knockback_timer = knockback_duration

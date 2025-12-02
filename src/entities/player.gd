class_name Player extends CharacterBody2D

@export var speed = 400
@onready var sprite := $Sprite2D


func get_input():
	if !Game.is_game_over():
		var input_direction = Input.get_vector("left", "right", "up", "down")
		velocity = input_direction * speed
		
		if input_direction != Vector2.ZERO:
			sprite.rotation = input_direction.angle() - PI / 2


func _physics_process(_delta):
	get_input()
	move_and_slide()
	

class_name Spotlight extends Building

@export var Speed_Debuff: float

@onready var Light_Hitbox: Area2D = $Pivot/LightArea
@onready var Light_Beam: Sprite2D = $Pivot/Light
@onready var Interact_Trigger: Area2D = $InteractTrigger
@onready var Interact_Text: Label = $InteractTrigger/Label
@onready var Stun_Timer: Timer = $"Stun Timer"


var zombies_in_spotlight: Array = []
var is_player_in_reach: bool = false
var is_on: bool = false

func _ready() -> void:
	Light_Beam.visible = false
	is_on = false
	Interact_Text.visible = false
	# comment lol
	
func _process(_delta: float) -> void:
	# If on and not stunned, slow the zombies down
	for zombie: Zombie in zombies_in_spotlight:
		if !zombie.is_stunned:
			if is_on:
				zombie.move_speed_multiplier = Speed_Debuff
			else:
				zombie.move_speed_multiplier = 1.0
	
	if Input.is_action_just_pressed("Interact"):
		if is_player_in_reach:
			if !is_on:
				# Turn Light On
				Light_Beam.visible = true
				is_on = true
				
				# Handle zombie stunning
				for zombie: Zombie in zombies_in_spotlight:
					zombie.move_speed_multiplier = 0.0
					zombie.is_stunned = true
				Stun_Timer.start()
				await Stun_Timer.timeout
				for zombie: Zombie in zombies_in_spotlight:
					zombie.move_speed_multiplier = 1.0
					zombie.is_stunned = false
			else:
				# Turn Light Off
				Light_Beam.visible = false
				is_on = false

func _on_light_area_body_entered(body: Node2D) -> void:
	if body is Zombie:
		zombies_in_spotlight.append(body)


func _on_light_area_body_exited(body: Node2D) -> void:
	if body is Zombie:
		zombies_in_spotlight.erase(body)
		body.move_speed_multiplier = 1.0


func _on_interact_trigger_body_entered(body: Node2D) -> void:
	if body is Player:
		is_player_in_reach = true
		Interact_Text.visible = true


func _on_interact_trigger_body_exited(body: Node2D) -> void:
	if body is Player:
		is_player_in_reach = false
		Interact_Text.visible = false

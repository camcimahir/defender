class_name Trap extends Building

@onready var Untriggered_Trap_Sprite: Sprite2D = $Untriggered_Trap
@onready var Triggered_Trap_Sprite: Sprite2D = $Triggered_Trap
@onready var Cooldown_Timer: Timer = $"Cooldown Timer"
@onready var Trap_Hitbox: Area2D = $Trap_Hitbox

var is_triggered: bool = false
var zombies_in_trap: Array = []


func _ready() -> void:
	Triggered_Trap_Sprite.visible = false
	
func _process(delta: float) -> void:
	pass

func _on_cooldown_timer_timeout() -> void:
	Untriggered_Trap_Sprite.visible = true
	Triggered_Trap_Sprite.visible = false


func _on_trap_hitbox_body_entered(body: Node2D) -> void:
	if body is Zombie:
		zombies_in_trap.append(body)
	
		if Cooldown_Timer.is_stopped():
			Untriggered_Trap_Sprite.visible = false
			Triggered_Trap_Sprite.visible = true
			for zombie: Zombie in zombies_in_trap:
				zombie.kill()
				zombies_in_trap.erase(zombie)
			
			Cooldown_Timer.start()

func _on_trap_hitbox_body_exited(body: Node2D) -> void:
	if body is Zombie:
		zombies_in_trap.erase(body)

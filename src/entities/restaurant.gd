extends Node

@export var damaged_texture0: Texture
@export var damaged_texture1: Texture
@export var damaged_texture2: Texture
@export var rubble_texture: Texture
@export var max_health: int
@export var damage_cooldown: float

@onready var _sprite: Sprite2D = $Sprite2D
@onready var _collider: CollisionShape2D = $CollisionShape2D
@onready var rubbleSound := $rubbleSound
@onready var explosionSound := $explosion

var _health: int
var _damage_cooldown: float
var _is_damageable: bool = false
var _attacking_zombies: Array[Zombie]

signal destroyed


func _ready() -> void:
	_health = max_health
	_damage_cooldown = damage_cooldown


func _process(delta: float) -> void:
	if _health > 0:
		if !_is_damageable:
			_damage_cooldown -= delta
			if _damage_cooldown <= 0.0: 
				_is_damageable = true
				_damage_cooldown = damage_cooldown
		elif _attacking_zombies.size() > 0:
			for zombie in _attacking_zombies:
				_get_damaged()
	elif !Game.is_game_over():
		emit_signal("destroyed")



func _get_damaged() -> void:
	if _health > 0:
		_is_damageable = false
		_health -= 1
		if _health < max_health:
			if _sprite.texture != damaged_texture0:
				rubbleSound.play()
				_sprite.texture = damaged_texture0
		if _health < max_health / 2.0:
			if _sprite.texture != damaged_texture1:
				_sprite.texture = damaged_texture1
				rubbleSound.play()
		if _health < max_health / 4.0:
			if _sprite.texture != damaged_texture2:
				_sprite.texture = damaged_texture2
				rubbleSound.play()
		if _health == 0:
			if _sprite.texture != rubble_texture:
				_sprite.texture = rubble_texture
				_collider.disabled = true
				_sprite.z_index = 0
				explosionSound.play()
			

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Zombie:
		print(_health)
		var knockback_direction = (body.global_position - Vector2(0, 0)).normalized()
		body.apply_knockback(knockback_direction, 1000.0, 0.12)
		if _attacking_zombies.find(body) == -1:
			_attacking_zombies.append(body)


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Zombie:
		var index = _attacking_zombies.find(body)
		if index != -1:
			_attacking_zombies.remove_at(index)
			

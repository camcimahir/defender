extends Node

@export var damaged_texture1: Texture
@export var damaged_texture2: Texture
@export var rubble_texture: Texture
@export var max_health: int
@export var damage_cooldown: float
@export var time_until_cleanup: float

@onready var _sprite: Sprite2D = $Sprite2D
@onready var _collider: CollisionShape2D = $CollisionShape2D

var _health: int
var _damage_cooldown: float
var _time_until_cleanup: float
var _is_damageable: bool = false
var _attacking_zombies: Array[Zombie]


func _ready() -> void:
	_health = max_health
	_damage_cooldown = damage_cooldown
	_time_until_cleanup = time_until_cleanup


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
	else:
		if _time_until_cleanup > 0:
			_time_until_cleanup -= delta
		else:
			queue_free()


func _get_damaged() -> void:
	if _health > 0:
		_is_damageable = false
		_health -= 1
		if _health < max_health:
			_sprite.texture = damaged_texture1
		if _health < max_health / 2:
			_sprite.texture = damaged_texture2
		if _health == 0:
			_sprite.texture = rubble_texture
			_collider.disabled = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Zombie:
		if _attacking_zombies.find(body) == -1:
			_attacking_zombies.append(body)


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Zombie:
		var index = _attacking_zombies.find(body)
		if index != -1:
			_attacking_zombies.remove_at(index)


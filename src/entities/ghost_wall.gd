extends Sprite2D

@export var rotate_degrees: float = 45


func _process(_delta: float) -> void:
	position = Game.get_grid().get_player_grid_cell().position


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("rotate_left"):
		rotation_degrees -= rotate_degrees
	if event.is_action_pressed("rotate_right"):
		rotation_degrees += rotate_degrees
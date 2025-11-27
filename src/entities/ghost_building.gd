extends Node2D

@export var rotate_degrees: float = 45

var buildings_dict: Dictionary = {}


func _ready() -> void:
	buildings_dict = { 0: $Wall, 1: $Spotlight, 2: $Trap }
	
	_change_ghost(0)


func _process(_delta: float) -> void:
	var player_grid_cell = Game.get_grid().get_player_grid_cell()
	if player_grid_cell and not player_grid_cell.is_building_in_cell():
		position = Game.get_grid().get_player_grid_cell().position
		visible = true;


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("rotate_left"):
		rotation_degrees -= rotate_degrees
	if event.is_action_pressed("rotate_right"):
		rotation_degrees += rotate_degrees


func _change_ghost(ghost_index: int):
	for child: Sprite2D in self.get_children():
		#print(child)
		#print(" == ")
		#print(buildings_dict[ghost_index])
		if child == buildings_dict[ghost_index]:
			child.visible = true
		else:
			child.visible = false

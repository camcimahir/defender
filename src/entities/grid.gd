class_name Grid extends Node
## A structure containing GridCells as children that stores and updates
## which cell the player is currently in

@export var initial_cell: GridCell

var _player_grid_cell: GridCell


func _ready() -> void:
	_player_grid_cell = initial_cell
	for grid_cell: GridCell in get_children():
		grid_cell.player_entered.connect(update_player_grid_cell.bind())


func get_player_grid_cell() -> GridCell:
	return _player_grid_cell


func update_player_grid_cell(new_cell: GridCell) -> void:
	if not new_cell:
		for grid_cell: GridCell in get_children():
			var overlapping = grid_cell.get_overlapping_bodies()
			for body in overlapping:
				if body is Player:
					_player_grid_cell = grid_cell
	else:
		_player_grid_cell = new_cell

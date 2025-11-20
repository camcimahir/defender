class_name Game extends Node

@onready var interface: Control = $CanvasLayer/Interface
@onready var ghost_wall: Sprite2D = $GhostWall

static var grid: Grid


func _ready() -> void:
	grid = get_node("Grid")

	for child in interface.get_children():
		if child is CreateBuildingButton:
			child.create_building_button_pressed.connect(_create_building.bind())


static func get_grid() -> Grid:
	return grid


func _create_building(building_prefab: PackedScene) -> void:
	var player_grid_cell = grid.get_player_grid_cell()
	var new_building = SceneManager.load_scene(player_grid_cell, building_prefab)
	new_building.rotation_degrees = ghost_wall.rotation_degrees
	grid.update_player_grid_cell(null)
	ghost_wall.position = Vector2.ZERO

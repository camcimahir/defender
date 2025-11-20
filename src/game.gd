class_name Game extends Node

@onready var interface: Control = $CanvasLayer/Interface

static var grid: Grid
static var player: Player
static var restaurant: StaticBody2D


func _ready() -> void:
	grid = get_node("Grid")
	player = get_node("Player")
	restaurant = get_node("Restaurant")

	for child in interface.get_children():
		if child is CreateBuildingButton:
			child.create_building_button_pressed.connect(_create_building.bind())


static func get_grid() -> Grid:
	return grid


static func get_player() -> Player:
	return player


static func get_restaurant() -> StaticBody2D:
	return restaurant


func _create_building(building_prefab: PackedScene) -> void:
	SceneManager.load_scene(grid.get_player_grid_cell(), building_prefab)
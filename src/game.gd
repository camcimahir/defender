class_name Game extends Node

@onready var interface: Control = $CanvasLayer/Interface
@onready var player_health: Control = $Player/CanvasLayer/PlayerHealth
@onready var ghost_building: Node2D = $Ghost

static var grid: Grid
static var player: Player
static var restaurant: StaticBody2D
static var game_over: bool


func _ready() -> void:
	grid = get_node("Grid")
	player = get_node("Player")
	restaurant = get_node("Restaurant")

	for child in interface.get_children():
		if child is Hotbar:
			child.create_building_button_pressed.connect(_create_building.bind())
			child.building_swapped.connect(_swap_building.bind())
	
	restaurant.destroyed.connect(_activate_game_over.bind("The restaurant was destroyed."))
	player_health.dead.connect(_activate_game_over.bind("You died."))


static func get_grid() -> Grid:
	return grid


static func get_player() -> Player:
	return player


static func get_restaurant() -> StaticBody2D:
	return restaurant


static func is_game_over() -> bool:
	return game_over


static func set_game_over(value: bool) -> void:
	game_over = value


func _activate_game_over(death_message: String) -> void:
	game_over = true
	interface.on_game_over(death_message)
	

func _swap_building(ghost_building_index: int):
	ghost_building._change_ghost(ghost_building_index)
	

func _create_building(building_prefab: PackedScene) -> void:
	if !game_over:
		var player_grid_cell = grid.get_player_grid_cell()
		if player_grid_cell and !player_grid_cell.is_building_in_cell():
			var new_building = SceneManager.load_scene(player_grid_cell, building_prefab)
			new_building.set_angle(ghost_building.rotation_degrees)
			grid.update_player_grid_cell(null)
			ghost_building.visible = false;

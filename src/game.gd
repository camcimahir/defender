extends Node

@onready var interface: Control = $CanvasLayer/Interface
@onready var grid: Node2D = $Grid


func _ready() -> void:
	for child in interface.get_children():
		if child is CreateBuildingButton:
			print("connected build button press event to create building function")
			child.create_building_button_pressed.connect(_create_building.bind())


func _create_building(building_prefab: PackedScene) -> void:
	SceneManager.load_scene(grid.get_player_grid_cell(), building_prefab)
	print("created new building")
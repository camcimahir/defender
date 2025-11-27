class_name Hotbar extends ItemList

@export var wall_prefab: PackedScene
@export var spotlight_prefab: PackedScene
@export var trap_prefab: PackedScene

var buildings_dict: Dictionary = {}
var currentBuildingIndex: int = 0

signal create_building_button_pressed
signal building_swapped


func _ready() -> void:
	buildings_dict = { 0: wall_prefab, 1: spotlight_prefab, 2: trap_prefab }
	self.select(currentBuildingIndex)
	
	self.set_process_input(false)
	
func _process(_delta: float) -> void:
	# Handle scroll wheel inputs to change selected item
	if Input.is_action_just_pressed("Hotbar Down"):
		if currentBuildingIndex > 0:
			currentBuildingIndex -= 1
			self.select(currentBuildingIndex)
			emit_signal("building_swapped", currentBuildingIndex)
		else:
			currentBuildingIndex = 2
			self.select(currentBuildingIndex)
			emit_signal("building_swapped", currentBuildingIndex)
	if Input.is_action_just_pressed("Hotbar Up"):
		if currentBuildingIndex < 2 : 
			currentBuildingIndex += 1
			self.select(currentBuildingIndex)
			emit_signal("building_swapped", currentBuildingIndex)
		else:
			currentBuildingIndex = 0
			self.select(currentBuildingIndex)
			emit_signal("building_swapped", currentBuildingIndex)
			
	# Place Building when space bar is pressed
	if Input.is_action_just_pressed("Place Building"):
		if buildings_dict[currentBuildingIndex] != null:
			emit_signal("create_building_button_pressed", buildings_dict[currentBuildingIndex])
		else:
			print(buildings_dict[currentBuildingIndex])
			print("buildings_dict[currentBuildingIndex] came out as whatever was printed right above this")


func _on_item_selected(index: int) -> void:
	currentBuildingIndex = index
	emit_signal("building_swapped", currentBuildingIndex)

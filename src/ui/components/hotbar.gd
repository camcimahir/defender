class_name Hotbar extends ItemList

@export var wall_prefab: PackedScene
@export var spotlight_prefab: PackedScene
@export var trap_prefab: PackedScene

@export var wall_cooldown: float
@export var spotlight_cooldown: float
@export var trap_cooldown: float
@export var wall_ammount: int
@export var spotlight_ammount: int
@export var trap_ammount: int

var buildings_dict: Dictionary = {}
var buildings_cooldowns: Dictionary = {}
var buildings_on_cooldown: Dictionary = {}
var building_ammounts: Dictionary = {}
var currentBuildingIndex: int = 0


signal create_building_button_pressed
signal building_swapped


func _ready() -> void:
	buildings_dict = { 0: wall_prefab, 1: spotlight_prefab, 2: trap_prefab }
	buildings_cooldowns = { 0: wall_cooldown, 1: spotlight_cooldown, 2: trap_cooldown}
	building_ammounts = { 0: wall_ammount, 1: spotlight_ammount, 2: trap_ammount}	
	buildings_on_cooldown = { 0: false, 1: false, 2: false}
	self.select(currentBuildingIndex)
	
	self.set_process_input(false)
	
	self.set_item_text(0, str(wall_ammount))
	self.set_item_text(1, str(spotlight_ammount))
	self.set_item_text(2, str(trap_ammount))
	
	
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
			if buildings_on_cooldown[currentBuildingIndex] == false && building_ammounts[currentBuildingIndex] > 0:
				var tempBuildingIndex = currentBuildingIndex
				buildings_on_cooldown[tempBuildingIndex] = true
				self.set_item_icon_modulate(currentBuildingIndex, Color(1.0, 0.349, 0.388, 1.0))
				building_ammounts[tempBuildingIndex] -= 1
				self.set_item_text(tempBuildingIndex, str(building_ammounts[tempBuildingIndex]))
				emit_signal("create_building_button_pressed", buildings_dict[tempBuildingIndex])
				await get_tree().create_timer(buildings_cooldowns[tempBuildingIndex]).timeout
				buildings_on_cooldown[tempBuildingIndex] = false
				self.set_item_icon_modulate(currentBuildingIndex, Color(1.0, 1.0, 1.0, 1.0))
		else:
			print(buildings_dict[currentBuildingIndex])
			print("buildings_dict[currentBuildingIndex] came out as whatever was printed right above this")


func _on_item_selected(index: int) -> void:
	currentBuildingIndex = index
	emit_signal("building_swapped", currentBuildingIndex)


func _on_wall_refresh_timer_timeout() -> void:
	if building_ammounts[0] < 10:
		building_ammounts[0] += 1;
		self.set_item_text(0, str(building_ammounts[0]))


func _on_spotlight_refresh_timer_timeout() -> void:
	if building_ammounts[0] < 10:
		building_ammounts[1] += 1
		self.set_item_text(1, str(building_ammounts[1]))


func _on_trap_refresh_timer_timeout() -> void:
	if building_ammounts[0] < 10: 
		building_ammounts[2] += 1
		self.set_item_text(2, str(building_ammounts[2]))

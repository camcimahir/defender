extends Control

var heart: TextureRect
var grid_container: GridContainer

@export var max_health: int = 5;

func _ready() -> void:
	heart = $GridContainer/TextureRect
	grid_container = $GridContainer
	
	grid_container.columns = max_health
	for i in max_health - 1:
		var clone = heart.duplicate()
		grid_container.add_child(clone)
	
func take_damage():
	if (grid_container.get_child_count() > 0):
		grid_container.get_child(grid_container.get_child_count() - 1).queue_free()
	
	if grid_container.get_child_count() == 0:
		pass # Implement going to the game over screen

class_name GridCell extends Area2D
## A child of the Grid that listens for collision with the Player

signal grid_cell_player_entered


func _on_area_entered(area: Area2D) -> void:
	if area.get_parent() is Player and not is_building_in_cell():
		emit_signal("grid_cell_player_entered", self)


func is_building_in_cell() -> bool:
	for child in get_children():
		if child is Building:
			return true
	return false

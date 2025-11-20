class_name GridCell extends Area2D
## A child of the Grid that listens for collision with the Player

signal grid_cell_player_entered


func _on_area_entered(area: Area2D) -> void:
	print("area entered")
	if area.get_parent() is Player:
		emit_signal("grid_cell_player_entered", self)

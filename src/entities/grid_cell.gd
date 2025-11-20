class_name GridCell extends Area2D
## A child of the Grid that listens for collision with the Player

signal grid_cell_player_entered


func _on_body_entered(body) -> void:
	if body is Player:
		print("player entered a new grid cell");
		emit_signal("grid_cell_player_entered", self)

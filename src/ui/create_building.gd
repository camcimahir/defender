class_name CreateBuildingButton extends Button

@export var building_prefab: PackedScene

signal create_building_button_pressed


func _on_pressed() -> void:
	print("build button pressed")
	emit_signal("create_building_button_pressed", building_prefab);

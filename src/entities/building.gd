class_name Building extends StaticBody2D

var pivot_node: Node2D


func _enter_tree() -> void:
	pivot_node = get_node_or_null("Pivot")


func set_angle(angle: float) -> void:
	if pivot_node:
		pivot_node.rotation_degrees = angle
	else:
		rotation_degrees = angle 
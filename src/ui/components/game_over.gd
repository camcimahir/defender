extends Node

signal restart_button_pressed


func _on_restart_button_pressed() -> void:
	emit_signal("restart_button_pressed")

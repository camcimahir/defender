extends Node

@onready var game_over_screen: Control = $GameOver
@onready var hotbar: Control = $Hotbar


func on_game_over() -> void:
	game_over_screen.visible = true
	hotbar.visible = false

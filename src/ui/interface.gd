extends Node

@onready var game_over_screen: Control = $GameOver
@onready var death_message_label: Label = $GameOver/DeathCause
@onready var hotbar: Control = $Hotbar


func on_game_over(death_message: String) -> void:
	game_over_screen.visible = true
	death_message_label.text = death_message
	hotbar.visible = false

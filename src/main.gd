extends Node

@export var game_scene: PackedScene

var _game_scene: Node2D

func _ready() -> void:
	# Connect any necessary signals here in the ready function
	_game_scene = SceneManager.load_scene(self, game_scene)
	var _game_over_screen: Control = _game_scene.find_child("GameOver", true)
	_game_over_screen.restart_button_pressed.connect(_restart.bind())


func _restart() -> void:
	SceneManager.unload_scene(_game_scene)
	Game.set_game_over(false)
	_game_scene = SceneManager.load_scene(self, game_scene)

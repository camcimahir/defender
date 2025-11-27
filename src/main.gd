extends Node

@export var game_scene: PackedScene


func _ready() -> void:
	# Connect any necessary signals here in the ready function
	SceneManager.load_scene(self, game_scene)

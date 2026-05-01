extends Node2D

@onready var enemy_aim: Node2D = $"../enemy_aim"


func _process(delta: float) -> void:
	look_at(enemy_aim.global_position)

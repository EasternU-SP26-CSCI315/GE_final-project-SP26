extends Node
@onready var enemy_aim: Node2D = $enemy_aim
@onready var enemy_arm: Node2D = $enemy_arm


func _process(delta: float) -> void:
	enemy_arm.look_at(enemy_aim.global_position)

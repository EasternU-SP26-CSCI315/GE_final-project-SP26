extends Node2D
@onready var bad_1_bullet_start: Node2D = $bad1_bullet_start




func _process(delta):
	Global.bad_Bullet_start_position = bad_1_bullet_start.global_position

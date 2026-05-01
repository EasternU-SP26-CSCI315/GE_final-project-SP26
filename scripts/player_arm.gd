extends Node2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var b_start_pos: Node2D = $BStart_pos


func _process(delta):
	look_at(get_global_mouse_position())
	
	if Global.on_start_screen == false:
		Global.Bullet_start_position = b_start_pos.global_position

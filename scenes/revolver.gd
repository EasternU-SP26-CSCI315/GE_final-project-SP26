extends Node2D
@onready var bullet_1: Sprite2D = $bullet_1
@onready var bullet_2: Sprite2D = $bullet_2
@onready var bullet_3: Sprite2D = $bullet_3
@onready var bullet_4: Sprite2D = $bullet_4
@onready var bullet_5: Sprite2D = $bullet_5
@onready var bullet_6: Sprite2D = $bullet_6


func _input(event: InputEvent) -> void:
	if Global.on_start_screen == false:
		if Global.bullet_count == 5:
			bullet_1.hide()
		elif Global.bullet_count == 4:
			bullet_2.hide()
		elif Global.bullet_count == 3:
			bullet_3.hide()
		elif Global.bullet_count == 2:
			bullet_4.hide()
		elif Global.bullet_count == 1:
			bullet_5.hide()
		elif Global.bullet_count == 0:
			bullet_6.hide()
		else:
			pass

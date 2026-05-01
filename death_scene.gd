extends Node2D
@onready var label: Label = $Control/VBoxContainer/Label


func _ready() -> void:
	label.text = "score = " + str(Global.curr_score)
	


func _on_q_button_pressed() -> void:
	get_tree().quit()


func _on_mm_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")

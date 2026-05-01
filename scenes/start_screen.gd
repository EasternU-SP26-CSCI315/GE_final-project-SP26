extends Node2D
@onready var start_screen: Node2D = $"."
const duel_scene= preload("res://scenes/screen_scenes/duel_scene.tscn")
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var highscore_text: Label = $highscore_text


func _on_lvl_selector_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/screen_scenes/level_selecter.tscn")


func _ready() -> void:
	Global.calculate_top_score()
	if Global.best_score <= 99:
		highscore_text.text = "HIGH SCORE = " + str(snappedf(Global.best_score, 0.0001))
	else:
		highscore_text.test = "HIGHSCORE = 0.0"


func _on_start_button_pressed() -> void:
	Global.level = 1
	Global.on_start_screen = false
	get_tree().change_scene_to_packed(duel_scene)



func _on_button_pressed() -> void:
	get_tree().quit()


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		audio_stream_player_2d.play()

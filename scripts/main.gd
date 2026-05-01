extends Node2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
const duel_scene= preload("res://scenes/screen_scenes/duel_scene.tscn")
@export var bullet: PackedScene

var bullet_count: int = 6
var on_start_screen: bool = true
@onready var level: int = 0

func _ready() -> void:
	get_tree().change_scene_to_file("res://scenes/screen_scenes/start_screen.tscn")
	

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		audio_stream_player_2d.play()

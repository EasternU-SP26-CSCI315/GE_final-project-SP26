extends Node
@onready var b_start_pos: Node2D = $BStart_pos

signal new_round_started

var bullet_count: int = 6
var on_start_screen: bool = true

var level: int = 0

var Bullet_start_position: Vector2

var bad_Bullet_start_position: Vector2

var enemy_health = 100

var round_2_started = false

var temp_score: int = 100

var player_health: int = 100


func get_bullet_slope(Start: Vector2, mouse_point: Vector2) -> Vector2 :
	return Vector2((mouse_point.x-Start.x), (mouse_point.y-Start.y))
	

var best_score: float = 0.0
var curr_score: float = 0.0

func calculate_top_score() -> void:
	if !(curr_score == 0 and best_score == 0):
		curr_score = temp_score - curr_score
		
		if curr_score > best_score:
			best_score = curr_score
		
		
func calculate_curr_score() -> String:
	var return_string: String
	var temp: int = 100
	return_string = str(temp - curr_score)
	
	
	return return_string

func check_player_health() -> bool:
	if player_health <= 0:
		return true
	else: 
		return false
		
		
func start_new_round() -> void:
	new_round_started.emit()
	enemy_health = 100
	bullet_count = 6

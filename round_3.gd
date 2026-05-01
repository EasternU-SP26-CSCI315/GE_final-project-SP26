extends Node2D


var start_timer: float = 3.0
var started: bool = false
var bullet_count: int = 6
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@export var bullet: PackedScene
@onready var round_3: Node2D = $"."
var mouse_pos: Vector2
@onready var bullet_start: Node2D = $player/player_arm/bullet_start
@onready var enemy_bullet_start: Node2D = $enemy/enemy_arm/enemy_bullet_start
@onready var enemy_aim: Node2D = $enemy/enemy_arm/enemy_aim
var enemy_shoot_timer: float = 0.1
@onready var label: Label = $win_scene/VBoxContainer/Label

var score_counter: float 
@onready var enemy_animations: AnimationPlayer = $enemy/enemy_animations
@onready var label_timer: Label = $Label_timer
@onready var death_scene: Node2D = $death_scene
@onready var player_animations: AnimationPlayer = $player/player_animations
@onready var win_scene: Node2D = $win_scene



var game_over: bool = false

var player_health: int = 100

var ehealth: int
var ebullets: int = 6



func _ready() -> void:
	ehealth = 200;

func _process(delta: float) -> void:
	if !game_over:
		if started == false:
			label_timer.text = str(ceil(start_timer))
			
			if start_timer <= 0.0:
				enemy_animations.play("aim")
				started = true
				
		if started == true :
			Global.curr_score += delta
			enemy_shoot_timer -= delta 
			if enemy_shoot_timer <= 0.0:
				enemy_shoot()
			
		start_timer -= delta
		
		if player_health <= 0 and not game_over:
			player_animations.play("death_animations")
			round_lost()
			
		if ehealth <= 0:
			game_over = true

	elif game_over and player_health > 0:
		round_won()
		
		




func _input(event: InputEvent) -> void:
	if started == true:
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if bullet_count > 0:
				audio_stream_player_2d.play()
				bullet_count -= 1
				shoot()


func shoot() -> void:
	if player_health > 0:
		var bullet_instance = bullet.instantiate() 
		round_3.add_child(bullet_instance)
		mouse_pos = get_viewport().get_mouse_position()
		bullet_instance.position = bullet_start.global_position
		bullet_instance.direction = (mouse_pos - bullet_start.global_position).normalized()





func enemy_shoot() -> void:
	if ebullets > 0:
		var enemy_bullet = bullet.instantiate()
		get_tree().current_scene.add_child(enemy_bullet)
		
		enemy_bullet.global_position = enemy_bullet_start.global_position
		enemy_bullet.direction = (enemy_aim.global_position - enemy_bullet_start.global_position).normalized()
		enemy_shoot_timer = 0.3
		ebullets -= 1
	
	pass



func _on_e_head_area_body_entered(body: Node2D) -> void:
	ehealth -= 60
	print(str(ehealth))


func _on_e_torso_area_body_entered(body: Node2D) -> void:
	ehealth -= 40
	print(str(ehealth))

func _on_efs_area_body_entered(body: Node2D) -> void:
	ehealth -= 20
	print(str(ehealth))


func round_lost() -> void:
	Global.curr_score = 0
	game_over = true
	death_scene.show()
	


func round_won() -> void:
	label.text = "FINAL SCORE = " + str(Global.curr_score)
	win_scene.show()
	




func _on_player_head_area_body_entered(body: Node2D) -> void:
	player_health -= 40
	print(str(player_health))
	

func _on_player_torso_area_body_entered(body: Node2D) -> void:
	player_health -= 40
	print(str(player_health))


	


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_mm_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")

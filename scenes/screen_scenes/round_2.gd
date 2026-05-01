extends Node

const next_round = preload("res://round_3.tscn")

@onready var player: Node2D = $player
@onready var revolver: Node2D = $revolver
@onready var label_timer: Label = $Label_timer
@export var bullet: PackedScene
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var round_2: Node2D = $"."
@onready var animation_player: AnimationPlayer = $enemy/AnimationPlayer
@onready var arm_animation: AnimationPlayer = $AnimationPlayer
@onready var death_scene: Node2D = $death_scene

var end_round_timer: float = 5.0
var en_dead: bool = false
var en_ammo_count = 6

var enemy_aim: Vector2 
var bullet_start_position: Vector2
var mouse_in: bool = false 
var countdown := 3.0
var started: bool = false
var mouse_pos: Vector2

var enemy_shoot_timer: float = 1.0
var enemy_shoot_delay: float = 0.75
@onready var enemy_bullet_start: Node2D = $enemy/enemy_arm/enemy_bullet_start
@onready var enemy_aim_node: Node2D = $enemy/enemy_arm/enemy_aim

var round_over: bool = false


func _ready() -> void:
	Global.start_new_round()
	Global.bullet_count = 6
	Global.level = 2




func _process(delta: float) -> void:
	if mouse_in && countdown >= 0:
		countdown -= delta
	if started == false && mouse_in == false:
		countdown = 3.0
	if countdown <= 0:
		if started == false:
			arm_animation.play("aim_player")
		started = true
		
	if en_dead == true:
		end_round_timer -= delta
		if end_round_timer <= 0:
			start_next_round()
	
	if started == true:
		enemy_shoot_timer -= delta
		
	if enemy_shoot_timer <= 0:
		enemy_shoot()
	label_timer.text = str(ceil(countdown))
	
	if Global.player_health <= 0 and round_over == false:
		death_scene.show()
		round_over = true
		

func _input(event: InputEvent) -> void:
	if started == true:
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if Global.bullet_count > 0:
				audio_stream_player_2d.play()
				Global.bullet_count -= 1
				shoot()



func shoot() -> void:
	var bullet_instance = bullet.instantiate() 
	round_2.add_child(bullet_instance)
	mouse_pos = get_viewport().get_mouse_position()
	bullet_start_position = get_node("player/arm/BStart_pos").get_global_position()
	bullet_instance.position = bullet_start_position
	bullet_instance.direction = (mouse_pos - bullet_start_position).normalized()











func _on_area_2d_mouse_entered() -> void:
	mouse_in = true
func _on_area_2d_mouse_exited() -> void:
	mouse_in = false


func _on_head_hitbox_body_entered(body: Node2D) -> void:
	if en_dead == false:
		animation_player.play("death_animation")
		en_dead = true


func start_next_round() -> void:
	get_tree().change_scene_to_packed(next_round)




func enemy_shoot() -> void:
	if en_dead == false and en_ammo_count > 0:
		var enemy_bullet = bullet.instantiate()
		get_tree().current_scene.add_child(enemy_bullet)
		
		enemy_bullet.global_position = enemy_bullet_start.global_position
		enemy_bullet.direction = (enemy_aim_node.global_position - enemy_bullet_start.global_position).normalized()
		enemy_shoot_timer = enemy_shoot_delay
		enemy_shoot_delay -= 0.1
		en_ammo_count -= 1
	
	pass
	
	
func player_died() -> void:
	Global.curr_score = 0
	death_scene.show()

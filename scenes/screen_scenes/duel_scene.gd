extends Node2D

const next_round = preload("res://scenes/screen_scenes/round_2.tscn")
@onready var bad_guy: Node2D = $Bad_guy
@onready var bad_1_arm: Node2D = $bad1_arm

##@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@export var bullet: PackedScene
@onready var gunshot: AudioStreamPlayer2D = $gunshot
@onready var count_down_label: Label = $count_down_label
@onready var bad_shooting_animation: AnimationPlayer = $bad_shooting_animation
@onready var death_scene: Node2D = $death_scene


var bullet_count: int = 6
var bad_bullet_count : int = 6

var is_mouse_inside: bool = false 
var countdown := 3.0

@onready var bad_1_aim: Node2D = $bad1aim
var bad_shoot_cooldown: float = 0.2
var bad_shoot_delay: float = 0.5
var enemy_health: int = 100
var started: bool = false

var match_end_countdown: float = 5.0

var player_dead: bool = false


func _ready() -> void:
	bad_guy.head_hit.connect(_on_head_hit)
	Global.start_new_round()



func _process(delta: float) -> void:
	bad_1_arm.look_at(bad_1_aim.position)			# the bad buy points at the aim marker at all times
	#bad_1_arm.position = get_node("Bad_guy/arm_positon").global_position
	if bad_shoot_cooldown > 0.0 and started == true:
			bad_shoot_cooldown -= delta
	
	if is_mouse_inside && countdown >= 0.0:			#starts the count down 
		countdown -= delta
		count_down_label.text = str(ceil(countdown))
	
	
	if countdown <= 0.0:					#if the count down goes down to 0 then the enemey can shoot 
		Global.curr_score += delta
		if Global.player_health <= 0:
			player_dead = true
		if started == false:
			bad_shooting_animation.play("level_1_aim")
			started = true
		_bad_shoot()						# badguy shoots 
		
	if player_dead:
		match_end_countdown -= delta
		end_round_scene()
	
	if Global.enemy_health <= 0 and player_dead == false:
		match_end_countdown -= delta
		if match_end_countdown <=0:
			start_next_round()


func _input(event: InputEvent) -> void:
	if countdown <= 0.0 and player_dead == false:				# can only interact with the mouse click if timer has reached 0
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if Global.on_start_screen == true:
				gunshot.play()


			if Global.on_start_screen == false && Global.bullet_count > 0:
				Global.bullet_count -= 1
				gunshot.play()
				
				print(Global.bullet_count)
				shoot()



func _on_start_area_mouse_entered() -> void:
	is_mouse_inside = true 

func _on_start_area_mouse_exited() -> void:
	is_mouse_inside = false
	if countdown > 0:
		countdown = 3.0


func shoot() -> void:
	var bullet = bullet.instantiate()
	get_tree().current_scene.add_child(bullet)

	bullet.position = Global.Bullet_start_position
	
	var mouse_pos = get_global_mouse_position()
	bullet.direction = (mouse_pos - Global.Bullet_start_position).normalized()



func _bad_shoot() -> void:
	if Global.enemy_health > 0:
		if bad_shoot_cooldown > 0.0 or bad_bullet_count == 0:		#if still on cooldown 
			return
			
		bad_shoot_cooldown = bad_shoot_delay
		
		
		var bad_bullet = bullet.instantiate()
		get_tree().current_scene.add_child(bad_bullet)
		
		bad_bullet.global_position = Global.bad_Bullet_start_position
		
		bad_bullet.direction = (bad_1_aim.global_position - Global.bad_Bullet_start_position ).normalized()
		bad_bullet_count -= 1
		
	pass




func _on_head_hit() -> void:
	enemy_health = 0



func start_next_round() -> void:
	get_tree().change_scene_to_packed(next_round)



func end_round_scene() -> void:
	Global.curr_score = 0
	death_scene.show()

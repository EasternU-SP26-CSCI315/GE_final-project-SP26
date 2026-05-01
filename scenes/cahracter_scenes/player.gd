extends Node2D

var player_health: int = 100
@onready var dead_amimation: AnimationPlayer = $dead_amimation
var dead_ani_played: bool = false
@onready var b_start_pos: Node2D = $arm/BStart_pos

func _ready() -> void:
	Global.new_round_started.connect(new_round)



func _process(delta: float) -> void:
	if Global.player_health <= 0 and dead_ani_played == false:
		dead_amimation.play("dead_animation")
		dead_ani_played = true
	
	Global.Bullet_start_position = b_start_pos.global_position




func _on_head_hitbox_body_entered(body: Node2D) -> void:
	Global.player_health -= 70
	print(str(Global.player_health))
	


func _on_torso_hitbox_body_entered(body: Node2D) -> void:
	Global.player_health -=  30
	print(str(Global.player_health))


func _on_waist_hitbox_body_entered(body: Node2D) -> void:
	Global.player_health -=20
	print(str(Global.player_health))


func new_round() -> void:
	dead_ani_played = false
	Global.player_health = 100

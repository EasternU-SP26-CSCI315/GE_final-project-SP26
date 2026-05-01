extends Node2D

@onready var collision_shape_2d: CollisionShape2D = $head/Area2D/CollisionShape2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var round_2_again =  

var Alive: bool = true 

func _ready() -> void:
	round_2_again.round_2_started.connect(arm_animation)



func _on_area_2d_body_entered(body: Node2D) -> void:
	if Alive == true:
		animation_player.play("head_shot")
		Alive = false 


func arm_animation() -> void:
	animation_player.play("aim_player")

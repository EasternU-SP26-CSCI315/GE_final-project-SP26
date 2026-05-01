extends Node2D

@onready var hat: Node2D = $hat
@onready var head: Node2D = $head
@onready var neck: Node2D = $neck
@onready var torso: Node2D = $torso
@onready var hips: Node2D = $hips
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var arm_positon: Node2D = $arm_positon
#@onready var cpu_particles_2d: CPUParticles2D = $CPUParticles2D
@onready var cpu_particles_2d: CPUParticles2D = $torso/CPUParticles2D
@onready var bad_1_arm: Node2D = $bad1_arm


var dead: bool = false
var chest_damage: bool = false
var health: int = 100

var tween = create_tween()

signal head_hit
signal torso_hit
signal neck_hit 
signal hips_hit 



func _ready() -> void:
	cpu_particles_2d.emitting = false
	pass




func get_health() -> int:
	return health


	
#func _on_hat_hitbox_body_entered(body: Node2D) -> void:
#	var hattween = create_tween()
#	hattween.set_parallel(true)
#	hattween.tween_property(hat, "position:x", 400.0, 1.0)\
#		.set_ease(Tween.EASE_IN_OUT)
#	.set_trans(Tween.TRANS_BOUNCE ).set_ease(Tween.EASE_OUT)  # different ease = arc!


func _on_head_hitbox_body_entered(body: Node2D) -> void:
	#emit_signal("hit_head")
	if health > 0 and dead == false:
		Global.enemy_health -= 75
		head_hit.emit()
		if health <= 0:
			animation_player.play("death_animation")
			dead = true


func _on_neck_hitbox_body_exited(body: Node2D) -> void:
	#emit_signal("hit_neck")
	print("hit the neck")
	if Global.enemy_health > 0:
		Global.enemy_health -= 59


func _on_torso_hitbox_body_entered(body: Node2D) -> void:
	#emit_signal("hit_torso")
	print("hit the torso")
	cpu_particles_2d.emitting = true
	if Global.enemy_health > 0:
		Global.enemy_health -= 40
		if chest_damage == false:
			chest_damage = true
			animation_player.play("chest_hit_animation")
	
	elif Global.enemy_health <= 0 and dead == false:
		dead = true
		animation_player.play("death_animation")

func _on_hips_hitbox_body_entered(body: Node2D) -> void:
	#emit_signal("hit_hips")
	print("hit the hips")
	if Global.enemy_health > 0:
		Global.enemy_health -= 20

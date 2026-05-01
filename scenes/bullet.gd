extends CharacterBody2D

@export var speed: float =  2000
var direction: Vector2

func _physics_process(delta):
	velocity = direction * speed
	move_and_slide()

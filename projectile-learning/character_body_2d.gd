extends CharacterBody2D

const PROJECTILE_SCENE = preload("res://projectile.tscn")

@export var speed = 400
@export var bullet_speed: int = 1000

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed

func _ready():
	var instantiated_projectile = PROJECTILE_SCENE.instantiate()
	instantiated_projectile.speed = bullet_speed
	add_sibling.call_deferred(instantiated_projectile)

func _physics_process(delta):
	get_input()
	move_and_slide()

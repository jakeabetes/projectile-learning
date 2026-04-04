extends CharacterBody2D

const PROJECTILE_SCENE = preload("res://projectile.tscn")

@export var speed = 400
@export var bullet_speed: int = 1000

@onready var weapon: Node2D = $Weapon
@onready var bulletOrigin: Node2D = $Weapon/Polygon2D/Node2D

func get_input():
	var global_mouse_position = get_global_mouse_position()
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed
	weapon.look_at(global_mouse_position)
	if Input.is_action_just_pressed("fire"):
		var dir = global_mouse_position - global_position
		shoot(dir.normalized())

func shoot(dir: Vector2):
	var instantiated_projectile = PROJECTILE_SCENE.instantiate()
	instantiated_projectile.position = bulletOrigin.global_position
	instantiated_projectile.dir = dir
	instantiated_projectile.speed = bullet_speed
	add_sibling.call_deferred(instantiated_projectile)

func _ready():
	pass

func _physics_process(delta):
	get_input()
	move_and_slide()
	

extends CharacterBody2D

const PROJECTILE_SCENE = preload("res://projectile.tscn")

@export var speed = 400
@export var bullet_speed: float = 1000

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed
	if Input.is_action_just_pressed("fire"):
		Globals.new_projectile.emit(
			ProjectileData.new(
				PROJECTILE_SCENE,
				(get_global_mouse_position() - global_position).normalized(), 
				global_position, 
				bullet_speed
			)
		)
		#var dir = get_global_mouse_position() - global_position
		#shoot(dir.normalized())

func shoot(dir: Vector2):
	var instantiated_projectile = PROJECTILE_SCENE.instantiate()
	instantiated_projectile.position = global_position
	instantiated_projectile.dir = dir
	instantiated_projectile.speed = bullet_speed
	add_sibling.call_deferred(instantiated_projectile)

func _ready():
	pass

func _physics_process(delta):
	get_input()
	move_and_slide()
	

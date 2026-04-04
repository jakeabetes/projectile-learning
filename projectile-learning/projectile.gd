extends Node2D

var speed = 750

func _physics_process(delta):
	position += transform.x * speed * delta

func _on_Bullet_body_entered(body):
	if body.is_in_group("mobs"):
		body.queue_free()
	queue_free()


#extends Node2D
#
#var speed: int
#
#var dir: Vector2

#func randomDir() -> Vector2:
	## Get a random position within a rectangle defined by two points
	#var min_x = -1
	#var max_x = 1
	#var min_y = -1
	#var max_y = 1
	#return Vector2(randf_range(min_x, max_x), randf_range(min_y, max_y))
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#position += (dir * speed * delta)
	
	

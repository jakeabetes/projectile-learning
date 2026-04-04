extends Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.new_projectile.connect(_new_projectile)

func _new_projectile(projectileData: ProjectileData) -> void:
	var instantiated_projectile = projectileData.projectileScene.instantiate()
	instantiated_projectile.position = projectileData.origin
	instantiated_projectile.dir = projectileData.direction
	instantiated_projectile.speed = projectileData.speed
	add_child.call_deferred(instantiated_projectile)

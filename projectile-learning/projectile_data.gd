extends Node
class_name ProjectileData

var projectileScene: PackedScene
var direction: Vector2
var origin: Vector2
var speed: float

func _init(inputProjectileScene: PackedScene, inputDirection: Vector2, inputOrigin: Vector2, inputSpeed: float) -> void:
	self.projectileScene = inputProjectileScene
	self.direction = inputDirection
	self.origin = inputOrigin
	self.speed = inputSpeed

class_name Bullet
extends Area2D

signal expired(bullet: Bullet)

const DEFAULT_LIFETIME := 8.0

var velocity := Vector2.ZERO
var lifetime := 0.0
var bounds := Rect2()   
var active := false

@onready var shape: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	_set_active(false)


func activate(pos: Vector2, dir: Vector2, speed: float, life := DEFAULT_LIFETIME) -> void:
	global_position = pos
	#rotation = dir.angle()
	velocity = dir * speed
	lifetime = life
	_set_active(true)
	#print("activated at ", pos, " bounds: ", bounds, " inside: ", bounds.has_point(pos))


func deactivate() -> void:
	if not active:
		return  
	_set_active(false)
	expired.emit(self)


func _set_active(on: bool) -> void:
	active = on
	visible = on
	set_physics_process(on)
	shape.set_deferred("disabled", not on) 


func _physics_process(delta: float) -> void:
	global_position += velocity * delta
	lifetime -= delta
	if lifetime <= 0.0 or not bounds.has_point(global_position):
		deactivate()

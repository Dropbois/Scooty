class_name BulletPool
extends Node2D

@export var bullet_scene: PackedScene
@export var initial_size := 200
@export var max_size := 42000
@export var bounds := Rect2(-3000, -3000, 20000, 20000)  #play area + margin, in world coords

var _available: Array[Bullet] = []
var _total := 0


func _ready() -> void:
	add_to_group("bullet_pool")
	for i in initial_size:
		_create_bullet()


func _create_bullet() -> void:
	var b := bullet_scene.instantiate() as Bullet
	b.bounds = bounds
	b.expired.connect(_on_bullet_expired)
	add_child(b)
	_available.append(b)
	_total += 1


func spawn(pos: Vector2, dir: Vector2, speed: float, lifetime := Bullet.DEFAULT_LIFETIME) -> Bullet:
	if _available.is_empty():
		if _total >= max_size:	
			return null 
		_create_bullet() 
	var b: Bullet = _available.pop_back()
	b.activate(pos, dir, speed, lifetime)
	return b


func _on_bullet_expired(b: Bullet) -> void:
	_available.append(b)

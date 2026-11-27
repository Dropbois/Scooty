extends Node2D

@export var fire_rate := 1.0
@export var bullets := 1
@export var speed := 50.0
@export var spin_speed := 60.0
@export var lifetime := 8.0

@export_range(-180.0, 180.0) var aim_degrees := 0.0 #center of theb bullet cone
@export_range(0.0, 360.0) var spread_degrees := 360.0 #total width of the cone

@export_range(0.0, 1.0) var bloom := 0.0 #total width of the cone

var cooldown := 0.0
var spin_offset := 0.0

@onready var bullet_pool := get_tree().get_first_node_in_group("bullet_pool") as BulletPool


func _physics_process(delta: float) -> void:
	spin_offset = wrapf(spin_offset + spin_speed * delta, 0.0, 360.0)

	cooldown -= delta
	while cooldown <= 0.0:
		cooldown += 1.0 / fire_rate
		fire()
	

func fire() -> void:
	var aim := deg_to_rad(aim_degrees + spin_offset)
	var spread := deg_to_rad(spread_degrees)

	for i in bullets:
		#var angle := aim
		var angle := aim + randf_range(-spread / 2.0, spread / 2.0) * bloom
		if bullets > 1:
			if spread_degrees >= 360.0:
				angle = (aim + TAU * i / bullets) + randf_range(-spread / 2.0, spread / 2.0) * bloom
			else:
				var t := float(i) / (bullets - 1)
				angle = aim + lerpf(-spread / 2.0, spread / 2.0, t) + randf_range(-spread / 2.0, spread / 2.0) * bloom

		bullet_pool.spawn(global_position, Vector2.from_angle(angle), speed, lifetime)

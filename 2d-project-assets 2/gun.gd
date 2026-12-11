extends Area2D

@export var fire_cooldown := 0.15
var _cooldown_timer := 0.0

func _physics_process(delta):
	look_at(get_global_mouse_position())

	if _cooldown_timer > 0.0:
		_cooldown_timer -= delta

	# Uses built-in left mouse button or an Input Map action named "shoot"
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and _cooldown_timer <= 0.0:
		shoot()
		_cooldown_timer = fire_cooldown

func shoot():
	const BULLET = preload("res://bullet.tscn")
	var new_bullet = BULLET.instantiate()
	new_bullet.global_position = %ShootingPoint.global_position
	new_bullet.global_rotation = %ShootingPoint.global_rotation
	%ShootingPoint.add_child(new_bullet)

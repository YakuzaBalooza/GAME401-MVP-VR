extends Node3D

@onready var cam : Camera3D = $Camera3D

@export var move_speed : float = 2.0
@export var rot_speed : float = 2.0
@export var rise_fall : float = 2.0

func _process(delta: float) -> void:
	if cam.current:
		var input_dir := Input.get_vector("MoveLeft", "MoveRight", "MoveForward", "MoveBackward", 0.5)
		if input_dir:
			var new := Vector3(input_dir.x, 0, input_dir.y).rotated(Vector3.UP, cam.global_rotation.y)
			position += new * delta * move_speed
		
		var look_dir := Input.get_vector("LookLeft", "LookRight", "LookUp", "LookDown", 0.5)
		if look_dir:
			cam.rotate_x(look_dir.y * -delta * rot_speed)
			cam.rotation.x = clampf(cam.rotation.x, -80, 80)
			rotate_y(look_dir.x * -delta * rot_speed)
		
		var y : float = 0.0
		if Input.is_action_pressed("FlyUp"): y += 1.0 * delta
		if Input.is_action_pressed("FlyDown"): y -= 1.0 * delta
		position.y += y * rise_fall

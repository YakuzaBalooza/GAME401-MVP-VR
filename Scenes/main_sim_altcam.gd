extends Node3D

@onready var cam : Camera3D = $Camera3D

func _process(delta: float) -> void:
	if cam.current:
		var input_dir := Input.get_vector("MoveLeft", "MoveRight", "MoveForward", "MoveBackward", 0.5)
		if input_dir:
			var new := Vector3(input_dir.x, 0, input_dir.y).normalized().rotated(Vector3.UP, cam.rotation.y)
			position += new * delta
		
		var look_dir := Input.get_vector("LookLeft", "LookRight", "LookUp", "LookDown", 0.5)
		if look_dir:
			cam.rotate_x(look_dir.y * -delta)
			rotate_y(look_dir.x * -delta)
		
		var y : float = 0.0
		if Input.is_action_pressed("FlyUp"): y += 1.0 * delta
		if Input.is_action_pressed("FlyDown"): y -= 1.0 * delta
		position.y += y

extends Camera3D
# Sourced and adapted from this:
# https://www.reddit.com/r/godot/comments/1oraj8w/how_to_set_up_a_smooth_first_person_cameraplayer/

# Camera script that requires no additional Node3D anchor/pivots.
# All rotations are interpolated in the process function,
# resulting in smooth motion no matter the physics tickrate.
# Uses quaternions to avoid gimbal lock.

const SENSITIVITY: float = 0.1
var twist_input: float = 0.0
var pitch_input: float = 0.0

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event: InputEvent) -> void:
	if current:
		if event is InputEventMouseMotion:
			twist_input -= event.screen_relative.x * SENSITIVITY
			pitch_input -= event.screen_relative.y * SENSITIVITY
			pitch_input = clamp(pitch_input, -85, 85)

func _process(delta: float) -> void:
	if current:
		var current_q = basis.get_rotation_quaternion()
		var twist_q = Quaternion(Vector3.UP, deg_to_rad(twist_input))
		var pitch_q = Quaternion(Vector3.RIGHT, deg_to_rad(pitch_input))
		var smoothed_q = current_q.slerp(twist_q * pitch_q, delta * 20.0)
		basis = Basis(smoothed_q)
		
		# Get the input direction, rotate to match camera view, handle velocity
		# TODO: For some reason WASD goes the complete wrong direction? Genuinely why is Godot like this
		#var input_dir := Input.get_vector("MoveLeft", "MoveRight", "MoveForward", "MoveBackward")
		#var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		#direction = direction.rotated(Vector3.UP, global_rotation.y)
		#if direction:
			#position.x = move_toward(position.x, position.x + direction.x, delta * 60 * SENSITIVITY)
			#position.z = move_toward(position.z, position.z + direction.z, delta * 60 * SENSITIVITY)
		#else:
			#position.x = move_toward(position.x, position.x + direction.x, delta * 60 * SENSITIVITY)
			#position.z = move_toward(position.z, position.z + direction.z, delta * 60 * SENSITIVITY)

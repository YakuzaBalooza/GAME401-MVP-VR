extends Node3D

##Whether camera is in third person view or not.
var cam_third : bool = false

func _ready() -> void:
	cam_third = false
	cam_view_normal()

func _on_sim_hud_try_cam_change() -> void:
	cam_third = !cam_third
	if cam_third:
		cam_view_third()
	else:
		cam_view_normal()

func cam_view_third() -> void:
	%CamArrow.show()
	%XRCamera3D.current = false
	%Camera3D.current = true
	Input.set_mouse_mode(Input.MOUSE_MODE_CONFINED_HIDDEN)

func cam_view_normal() -> void:
	%CamArrow.hide()
	%Camera3D.current = false
	%XRCamera3D.current = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

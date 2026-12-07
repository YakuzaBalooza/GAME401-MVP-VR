extends Node3D
#Simulator scene's main script, handling interactions between scene children.

##Whether camera is in third person view or not.
var cam_third : bool = false

func _ready() -> void:
	#Default to normal, first-person view
	cam_third = false
	cam_view_normal()

func _on_sim_hud_try_cam_change() -> void:
	#Flip the state of cam_third flag, then update currently used camera accordingly
	cam_third = !cam_third
	if cam_third:
		cam_view_third()
	else:
		cam_view_normal()

##Change the camera view to the third-person camera.
func cam_view_third() -> void:
	%CamArrow.show()
	%XRCamera3D.current = false
	%Camera3D.current = true

##Change the camera view to the first-person camera.
func cam_view_normal() -> void:
	%CamArrow.hide()
	%Camera3D.current = false
	%XRCamera3D.current = true

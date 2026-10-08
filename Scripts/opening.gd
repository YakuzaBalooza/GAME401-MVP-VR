extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	%MainTxt.hide()
	%SimTxt.hide()

func _on_main_mouse_entered() -> void:
	%MainTxt.show()
func _on_main_mouse_exited() -> void:
	%MainTxt.hide()
func _on_main_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")

func _on_simulator_mouse_entered() -> void:
	%SimTxt.show()
func _on_simulator_mouse_exited() -> void:
	%SimTxt.hide()
func _on_simulator_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_sim.tscn")

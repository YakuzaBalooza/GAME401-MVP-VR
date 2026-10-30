extends Control

var cur_data : EventData

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Hud/opening.tscn")

func _on_data_list_on_data_update(d: EventData) -> void:
	cur_data = d
	update()

func update() -> void:
	%Name.text = cur_data.name
	%Desc.text = cur_data.description
	%Generator.update(cur_data)

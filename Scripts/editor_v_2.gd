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
	%GeneratorV2.update(cur_data)

func _on_generator_on_generate(d: EventData) -> void:
	ResourceSaver.save(d, "user://event_" + d.name + "_" + d.date + ".tres")

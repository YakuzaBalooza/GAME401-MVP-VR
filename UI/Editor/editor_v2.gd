extends Control

var cur_data : EventData

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://UI/Opening/opening.tscn")

func _on_generator_on_generate(d: EventData) -> void:
	var data = d
	ResourceSaver.save(data, "user://experiments/ev_" + data.name + "_" + data.date + ".tres")
	%DataListV2._ready()
	
	#Save generated events to CSV file
	CsvMgr.save_csv("ev_" + data.name, data.events)

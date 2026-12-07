extends Control
#EditorV2 is the second major iteration of the Event Editor.
#This script handles interactions between children scenes.

func _on_back_pressed() -> void:
	#Return to Opening menu
	get_tree().change_scene_to_file("res://UI/Opening/opening.tscn")

func _on_generator_on_generate(d: EventData) -> void:
	#Save provided EventData information to file, then refresh list UI
	var data = d
	ResourceSaver.save(data, "user://experiments/ev_" + data.name + "_" + data.date + ".tres")
	%DataListV2._ready()
	
	#Save generated events to CSV file as well
	CsvMgr.save_csv("ev_" + data.name, data.events)

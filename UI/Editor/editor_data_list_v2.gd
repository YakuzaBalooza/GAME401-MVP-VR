class_name EditorDataList extends Control
#EventDataList handles displaying all existing EventData files.
#It does this by instancing EditorDataListItem in a loop of existing files.

func _ready() -> void:
	make_buttons()

##String paths to existing EventData files.
var res_paths : Array[String]

##Creates a new set of EditorDataListItem UI with existing EventData files.
func make_buttons() -> void:
	#Delete existing button children
	for c in %Buttons.get_children():
		if c is EditorDataListItem:
			c.queue_free()
	
	#Reset string paths
	res_paths.clear()
	
	#Loop and append EventData file paths to string paths array
	for f in DirAccess.get_files_at("user://experiments/"):
		if (f.contains("event") or f.contains("ev_")) and (f.contains(".tres")):
			res_paths.append("user://experiments/" + f)
	
	#For each path, instance a new EditorDataListItem and initialize with path
	for p in res_paths:
		var spawn = load("res://UI/Editor/SubWidget/editor_data_list_item.tscn")
		var inst = spawn.instantiate()
		%Buttons.add_child(inst)
		inst.setup(p, self)

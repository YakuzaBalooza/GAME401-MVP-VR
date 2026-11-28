class_name EditorDataList extends Control

func _ready() -> void:
	make_buttons()

var res_paths : Array[String]
func make_buttons() -> void:
	for c in %Buttons.get_children():
		if c is EditorDataListItem:
			c.queue_free()
	
	res_paths.clear()
	for f in DirAccess.get_files_at("user://experiments/"):
		if (f.contains("event") or f.contains("ev_")) and (f.contains(".tres")):
			res_paths.append("user://experiments/" + f)
	
	for p in res_paths:
		var spawn = load("res://UI/Editor/SubWidget/editor_data_list_item.tscn")
		var inst = spawn.instantiate()
		%Buttons.add_child(inst)
		inst.setup(p, self)

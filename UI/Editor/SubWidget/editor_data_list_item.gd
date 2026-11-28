class_name EditorDataListItem extends Panel

var data : EventData
var res_path : String
var list_ref : EditorDataList
func setup(path: String, list: EditorDataList) -> void:
	res_path = path
	data = ResourceLoader.load(res_path)
	%Name.text = data.name
	%Date.text = data.date
	list_ref = list

func _on_delete_pressed() -> void:
	DirAccess.remove_absolute(res_path)
	list_ref._ready()

class_name EditorDataListItem extends Panel

var data : EventData
var res_path : String
func setup(path: String) -> void:
	res_path = path
	data = ResourceLoader.load(res_path)
	print(res_path)
	%Name.text = data.name
	%Date.text = data.date

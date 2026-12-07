class_name EditorDataListItem extends Panel
#EventDataListItem is the EventData UI entries shown in the Event Editor.
#This UI is created by EditorDataList and handles displaying provided EventData info.
#It also handles deleting itself and its EventData file, if button is pressed.

##Reference to assigned EventData information.
var data : EventData
##String path to assigned EventData file.
var res_path : String
##Reference to EditorDataList parent, for refreshing on deletion.
var list_ref : EditorDataList

##Initialize using provided path to EventData file.
func setup(path: String, list: EditorDataList) -> void:
	res_path = path
	data = ResourceLoader.load(res_path)
	%Name.text = data.name
	%Date.text = data.date
	list_ref = list

##Delete self and EventData file, followed by refreshing EditorDataList parent.
func _on_delete_pressed() -> void:
	DirAccess.remove_absolute(res_path)
	list_ref._ready()

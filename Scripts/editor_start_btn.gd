class_name EditorStartBtn extends Button

signal btn_go(data: EventData)
signal btn_gone

var data : EventData
var res_path : String
func setup(path: String) -> void:
	res_path = path
	data = ResourceLoader.load(res_path)
	%Name.text = data.name
	%Date.text = data.date

func _on_pressed() -> void:
	btn_go.emit(data)

func _on_delete_pressed() -> void:
	btn_gone.emit()
	DirAccess.remove_absolute(res_path)
	queue_free()

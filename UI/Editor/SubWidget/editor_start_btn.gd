class_name EditorStartBtn extends Button

signal btn_go(data: EventData)
signal btn_gone
signal highlight(btn: EditorStartBtn)

var data : EventData
var res_path : String
func setup(path: String) -> void:
	res_path = path
	data = ResourceLoader.load(res_path)
	print(res_path)
	%Name.text = data.name
	%Date.text = data.date

func _on_pressed() -> void:
	btn_go.emit(data)
	highlight.emit(self)

func _on_delete_pressed() -> void:
	btn_gone.emit()
	DirAccess.remove_absolute(res_path)
	queue_free()

func set_highlighted(h: bool) -> void:
	if h: self_modulate = Color.CYAN
	else: self_modulate = Color.WHITE

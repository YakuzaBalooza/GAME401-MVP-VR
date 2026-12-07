class_name EditorStartBtn extends Button
#EditorStartBtn is used exclusively in Opening (despite its name; was used before in Editor but repurposed).
#It displays EventData information and, when clicked, sets global data ref to it.

##Emitted when button is pressed.
signal btn_go(data: EventData)
##Emitted when button is removed.
signal btn_gone
##Emitted when button is highlighted.
signal highlight(btn: EditorStartBtn)

##Reference to EventData information.
var data : EventData
##String path to EventData file.
var res_path : String

##Initialize using provided EventData file path.
func setup(path: String) -> void:
	res_path = path
	data = ResourceLoader.load(res_path)
	%Name.text = data.name
	%Date.text = data.date

func _on_pressed() -> void:
	btn_go.emit(data)
	highlight.emit(self)

func _on_delete_pressed() -> void:
	btn_gone.emit()
	DirAccess.remove_absolute(res_path)
	queue_free()

##Changes color to indicate if highlighted/selected. Currently unused.
func set_highlighted(h: bool) -> void:
	if h: self_modulate = Color.CYAN
	else: self_modulate = Color.WHITE

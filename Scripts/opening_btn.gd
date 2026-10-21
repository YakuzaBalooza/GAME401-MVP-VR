class_name OpeningBtn extends Button

signal btn_hover(s: String)

@export var Subtitle : String

func _on_mouse_entered() -> void:
	btn_hover.emit(Subtitle)
func _on_mouse_exited() -> void:
	btn_hover.emit("")

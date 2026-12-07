class_name OpeningBtn extends Button
#OpeningBtn is the UI button used in Opening to switch to the given scene.

##Emitted when this button is hovered over, sending Subtitle to show on screen.
signal btn_hover(s: String)

##The text to show on screen when this button is hovered.
@export var Subtitle : String

#Logic for handling subtitle button hover
func _on_mouse_entered() -> void:
	btn_hover.emit(Subtitle)
func _on_mouse_exited() -> void:
	btn_hover.emit("")

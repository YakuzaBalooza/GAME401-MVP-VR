class_name EditorEvBtn extends Button

var id : int = 0

signal ev_edit(i: int)
signal ev_delete(i: int)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and button_pressed:
		match event.button_index:
			MOUSE_BUTTON_LEFT:
				ev_edit.emit(id)
			MOUSE_BUTTON_RIGHT:
				ev_delete.emit(id)

func update(event: ItemEvent) -> void:
	$Label.text = event.action.to_upper()
	match event.action:
		"wait":
			modulate = Color.WHITE
		"rise":
			modulate = Color.SPRING_GREEN
		"fall":
			modulate = Color.RED
	
	#1 second equals 64 pixels on the screen for displaying this button
	custom_minimum_size.x = event.time * 64.0

func set_highlighted(highlight: bool) -> void:
	if highlight: self_modulate = Color.CYAN
	else: self_modulate = Color.WHITE

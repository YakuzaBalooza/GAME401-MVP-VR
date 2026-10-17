class_name EditorEvEdit extends Control

signal update(row_id: int, event_id: int, event: ItemEvent)
signal start_rotation_edit()

var cur_row : int
var cur_event_id : int
var cur_event : ItemEvent

func setup(row_id: int, event_id: int, event: ItemEvent) -> void:
	cur_row = row_id
	cur_event_id = event_id
	cur_event = event
	
	match cur_event.action:
		"wait":
			%Action.select(0)
		"rise":
			%Action.select(1)
		"fall":
			%Action.select(2)
	
	%Time.text = str(cur_event.time)
	%Rotation.text = str(cur_event.rotation)
	%Mesh.select(cur_event.mesh_id)

func update_button() -> void:
	update.emit(cur_row, cur_event_id, cur_event)

func _on_action_item_selected(index: int) -> void:
	match index:
		0: cur_event.action = "wait"
		1: cur_event.action = "rise"
		2: cur_event.action = "fall"
	update_button()

func _on_time_text_submitted(new_text: String) -> void:
	cur_event.time = float(new_text)
	update_button()

func _on_rotation_edit_pressed() -> void:
	start_rotation_edit.emit()

func _on_mesh_item_selected(index: int) -> void:
	cur_event.mesh_id = index
	update_button()

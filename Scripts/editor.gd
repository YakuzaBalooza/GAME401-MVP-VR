class_name Editor extends Control

func _ready() -> void:
	for c in %Rows.get_children():
		c.connect("edit", row_edit)
	init_data()

func init_data() -> void:
	if Global.cur_data:
		var cur_data = Global.cur_data
		for i in cur_data.events:
			%Rows.get_child(i.item_id).make_button(i)
		
		%Name.text = cur_data.name
		%Desc.text = cur_data.description

var cur_ev_btn : EditorEvBtn
func row_edit(row_id: int, event_id: int, event: ItemEvent, btn: EditorEvBtn) -> void:
	%Edit.setup(row_id, event_id, event)
	if cur_ev_btn:
		cur_ev_btn.set_highlighted(false)
	cur_ev_btn = btn
	cur_ev_btn.set_highlighted(true)
func _on_edit_update(row_id: int, event_id: int, event: ItemEvent) -> void:
	%Rows.get_child(row_id).update_button(event_id, event)

func _on_edit_start_rotation_edit() -> void:
	pass # Replace with function body.

func save_to_file() -> void:
	var data : EventData = EventData.new()
	for c in %Rows.get_children():
		data.events.append_array(c.events)
	data.name = %Name.text
	data.description = %Desc.text
	data.date = Time.get_date_string_from_system()
	ResourceSaver.save(data, "user://event_" + data.name + "_" + data.date + ".tres")

func _on_save_pressed() -> void:
	save_to_file()
func _on_reset_pressed() -> void:
	get_tree().reload_current_scene()
func _on_exit_pressed() -> void:
	get_tree().quit()

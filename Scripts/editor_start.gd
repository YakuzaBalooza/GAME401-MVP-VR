class_name EditorStart extends Control

func _ready() -> void:
	reset()
	make_buttons()

var res_paths : Array[String]
func make_buttons() -> void:
	for c in %Buttons.get_children():
		if c is EditorStartBtn:
			c.queue_free()
	
	res_paths.clear()
	for f in DirAccess.get_files_at("user://"):
		if f.contains("event"):
			res_paths.append(f)
	
	for p in res_paths:
		var spawn = load("res://Scenes/Hud/editor_start_btn.tscn")
		var inst = spawn.instantiate()
		%Buttons.add_child(inst)
		inst.setup("user://" + p)
		inst.connect("btn_go", update)
		inst.connect("btn_gone", reset)

var cur_data : EventData
func update(d: EventData) -> void:
	cur_data = d
	%Name.text = cur_data.name
	%Date.text = cur_data.date
	%Desc.text = cur_data.description
	%Edit.disabled = false

func reset() -> void:
	cur_data = null
	%Name.text = "..."
	%Date.text = "..."
	%Desc.text = "..."
	%Edit.disabled = true

func _on_new_pressed() -> void:
	var new : EventData = EventData.new()
	new.name = "New Event"
	new.date = Time.get_date_string_from_system()
	new.description = "A new, blank event resource."
	ResourceSaver.save(new, "user://event_" + new.date + ".tres")
	make_buttons()

func _on_edit_pressed() -> void:
	Global.cur_data = cur_data
	get_tree().change_scene_to_file("res://Scenes/Hud/editor.tscn")

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Hud/opening.tscn")

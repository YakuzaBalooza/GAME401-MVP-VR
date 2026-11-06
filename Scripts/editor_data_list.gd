extends Control

signal on_data_update(d: EventData)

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
		if f.contains("event") or f.contains("ev"):
			res_paths.append(f)
			print(f)
	
	for p in res_paths:
		var spawn = load("res://Scenes/Hud/editor_start_btn.tscn")
		var inst = spawn.instantiate()
		%Buttons.add_child(inst)
		inst.setup("user://" + p)
		inst.connect("btn_go", update)
		inst.connect("btn_gone", reset)
		inst.connect("highlight", highlight)

var cur_data : EventData
func update(d: EventData) -> void:
	cur_data = d
	on_data_update.emit(cur_data)

func reset() -> void:
	cur_data = null

var cur_btn_highlight : EditorStartBtn
func highlight(btn: EditorStartBtn) -> void:
	if cur_btn_highlight: cur_btn_highlight.set_highlighted(false)
	cur_btn_highlight = btn
	btn.set_highlighted(true)

func _on_new_pressed() -> void:
	var new : EventData = EventData.new()
	#TODO: Create a duplicated "New Event [n]" name if new resource already exists (?)
	new.name = "20;0;0;Button,Bell,Bottle;Forward"
	new.date = Time.get_date_string_from_system()
	ResourceSaver.save(new, "user://ev_" + new.name + "_" + new.date + ".tres")
	make_buttons()

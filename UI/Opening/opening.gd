extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Ensure directories exist
	var dirs := ["experiments", "replays", "csv"]
	for d in dirs:
		if !DirAccess.dir_exists_absolute("user://" + d + "/"):
			DirAccess.make_dir_absolute("user://" + d + "/")
	
	%Label.text = ""
	for c in %Btns.get_children():
		c.connect("btn_hover", do_label)
	make_buttons()
	%Main.disabled = true

func do_label(s: String) -> void:
	%Label.text = s

func _on_main_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")
func _on_simulator_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_sim.tscn")
func _on_editor_pressed() -> void:
	get_tree().change_scene_to_file("res://UI/Editor/editor_v2.tscn")

var res_paths : Array[String]
func make_buttons() -> void:
	for c in %Buttons.get_children():
		if c is EditorStartBtn:
			c.queue_free()
	
	res_paths.clear()
	for f in DirAccess.get_files_at("user://experiments/"):
		if (f.contains("event") or f.contains("ev_")) and (f.contains(".tres")):
			res_paths.append(f)
	
	for p in res_paths:
		var spawn = load("res://UI/Editor/SubWidget/editor_start_btn.tscn")
		var inst = spawn.instantiate()
		%Buttons.add_child(inst)
		inst.setup("user://experiments/" + p)
		inst.connect("btn_go", update)

func update(d: EventData) -> void:
	Global.cur_data = d
	%Main.disabled = false
	%Main.tooltip_text = "Begin the experiment in the main game scene."

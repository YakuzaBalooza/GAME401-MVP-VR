extends Control
#Opening is where the user can access the main game, Event Editor, and Simulator scenes.
#This script handles connections between its children.

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Ensure directories used exist; if not, create them
	var dirs := ["experiments", "replays", "csv"]
	for d in dirs:
		if !DirAccess.dir_exists_absolute("user://" + d + "/"):
			DirAccess.make_dir_absolute("user://" + d + "/")
	
	#Initialize other information to default values
	%Label.text = ""
	for c in %Btns.get_children():
		c.connect("btn_hover", do_label)
	make_buttons()
	%Main.disabled = true

##Changes the subtitle message shown on screen to the provided text.
func do_label(s: String) -> void:
	%Label.text = s

func _on_main_pressed() -> void: #Switch to main game scene
	get_tree().change_scene_to_file("res://Scenes/main.tscn")
func _on_simulator_pressed() -> void: #Switch to Simulator
	get_tree().change_scene_to_file("res://Scenes/main_sim.tscn")
func _on_editor_pressed() -> void: #Switch to Event Editor
	get_tree().change_scene_to_file("res://UI/Editor/editor_v2.tscn")

#This whole block of code below is copied from EventDataList.
#It's repurposed here for EditorStartBtn rather than EventDataListItem.
var res_paths : Array[String]
func make_buttons() -> void:
	#Delete existing button children
	for c in %Buttons.get_children():
		if c is EditorStartBtn:
			c.queue_free()
	
	#Reset string paths
	res_paths.clear()
	
	#Loop and append EventData file paths to string paths array
	for f in DirAccess.get_files_at("user://experiments/"):
		if (f.contains("event") or f.contains("ev_")) and (f.contains(".tres")):
			res_paths.append(f)
	
	#For each path, instance a new EditorStartBtn and initialize with path
	for p in res_paths:
		var spawn = load("res://UI/Editor/SubWidget/editor_start_btn.tscn")
		var inst = spawn.instantiate()
		%Buttons.add_child(inst)
		inst.setup("user://experiments/" + p)
		inst.connect("btn_go", update)

##Update global values and Main Game button state, called when EventData is selected.
func update(d: EventData) -> void:
	Global.cur_data = d
	%Main.disabled = false
	%Main.tooltip_text = "Begin the experiment in the main game scene."

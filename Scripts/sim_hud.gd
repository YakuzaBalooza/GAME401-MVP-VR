class_name SimHud extends Control

signal try_cam_change

@export var BoardRef : Node3D
@export var Descriptions : Array[String]
@export var Warnings : Array[String]

var cur_data : ReplayData
var frame : int = 0
var sim_active : bool = false
#var event_id : int = 0  //goes unused
var event_queue : Array[String]

func _ready() -> void:
	btn_desc(3)

func btn_desc(i: int) -> void:
	%Desc.text = Descriptions[i]

func btn_warn(i: int) -> void:
	%Warn.text = Warnings[i]
	%WarnAnim.play("Warn")

func _on_load_pressed() -> void:
	var dialog = FileDialog.new()
	dialog.set_file_mode(FileDialog.FILE_MODE_OPEN_FILE)
	dialog.set_access(FileDialog.ACCESS_FILESYSTEM)
	dialog.set_use_native_dialog(true)
	dialog.connect("file_selected", setup)
	dialog.current_path = OS.get_user_data_dir()
	add_child(dialog)
	dialog.popup_centered_ratio()

func setup(s: String) -> void:
	if !sim_active:
		if s.contains("replay") and s.contains(".tres"):
			cur_data = ResourceLoader.load(s)
			Global.rng.seed = cur_data.rng_seed
			update()
			event_queue = cur_data.events
		else:
			btn_warn(3)
	else:
		btn_warn(2)

func update() -> void:
	%Date.text = cur_data.date
	%Seed.text = str(cur_data.rng_seed)
	%Frame.text = str(cur_data.frames)

func _on_start_pressed() -> void:
	if cur_data:
		if !sim_active:
			sim_active = true
			add_event_to_ui("0;Starting replay playback.")
		else:
			btn_warn(1)
	else:
		btn_warn(0)

func _physics_process(_delta: float) -> void:
	if sim_active:
		if frame >= cur_data.camera_transform.size():
			sim_active = false
			add_event_to_ui(str(frame) + ";" + "Replay finished.")
			%Scroll.vertical_scroll_mode = %Scroll.SCROLL_MODE_AUTO
		else:
			process_frame(frame)
			try_events_on_this_frame()
			frame += 1

func process_frame(f: int) -> void:
	##Process test input
	#for i in range(1, 10):
		#if cur_data.get("input_test" + str(i))[f]:
			#BoardRef.test_hit(i-1)
	#if cur_data.input_testStart[f]:
		#BoardRef.start_game()
	
	#Process controller and camera transforms
	%XRCamera3D.transform = cur_data.camera_transform[f]
	%LeftHand.transform = cur_data.controller_transform_left[f]
	%RightHand.transform = cur_data.controller_transform_right[f]

func _on_reset_pressed() -> void:
	Global.whack_active = false
	Global.score = 0
	Global.whack_time_left = 0
	get_tree().reload_current_scene()

func _on_load_mouse_entered() -> void:
	btn_desc(0)
func _on_start_mouse_entered() -> void:
	btn_desc(1)
func _on_reset_mouse_entered() -> void:
	btn_desc(2)
func _on_camera_mouse_entered() -> void:
	btn_desc(4)

func _on_load_mouse_exited() -> void:
	btn_desc(3)
func _on_start_mouse_exited() -> void:
	btn_desc(3)
func _on_reset_mouse_exited() -> void:
	btn_desc(3)
func _on_camera_mouse_exited() -> void:
	btn_desc(3)

func try_events_on_this_frame() -> void:
	var a : Array[String] #String array for possible events this frame.
	
	#Loop through all events, append to a if frame matches current frame.
	for e in event_queue:
		var i := int(e.left(e.find(";")))
		if frame == i:
			a.append(e)
	
	#Loop through all queued events for this frame and add to UI.
	if a.size() > 0: #Only try to do so though if array is populated!
		for s in a:
			add_event_to_ui(s)

func add_event_to_ui(s: String) -> void:
	var txt : EventTxt = EventTxt.new()
	txt.setup(s)
	%Events.add_child(txt)
	%Scroll.set_deferred("scroll_vertical", %Scroll.get_v_scroll_bar().max_value)

func _on_camera_pressed() -> void:
	try_cam_change.emit()

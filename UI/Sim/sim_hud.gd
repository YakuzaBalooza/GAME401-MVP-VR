class_name SimHud extends Control
#SimHud is used in the Simulator to play back past experiments, using ReplayData.
#This is basically the "main script" for the Simulator.

##Emitted when the camera change button is clicked.
signal try_cam_change

##Reference to Board object in scene.
@export var BoardRef : Node3D
##Button descriptions to show on screen.
@export var Descriptions : Array[String]
##Warning messages to show on screen.
@export var Warnings : Array[String]

##Current ReplayData being worked with.
var cur_data : ReplayData
##Current frame of playback.
var frame : int = 0
##Whether the simulator is active or not (meaning a replay is active).
var sim_active : bool = false
##Queue of TrialEvents (game events) in this replay.
var event_queue : Array[TrialEvent]

func _ready() -> void:
	btn_desc(3)
	$Controls.hide()

##Shows the given description text on screen, using an array index into Descriptions.
func btn_desc(i: int) -> void:
	%Desc.text = Descriptions[i]

##Shows the given warning message on screen, using an array index into Warnings.
func btn_warn(i: int) -> void:
	%Warn.text = Warnings[i]
	%WarnAnim.play("Warn")

func _on_load_pressed() -> void:
	#Open file dialog to prompt user to select ReplayData file.
	var dialog = FileDialog.new()
	dialog.set_file_mode(FileDialog.FILE_MODE_OPEN_FILE)
	dialog.set_access(FileDialog.ACCESS_FILESYSTEM)
	dialog.set_use_native_dialog(true)
	dialog.connect("file_selected", setup)
	dialog.current_path = OS.get_user_data_dir()
	add_child(dialog)
	dialog.popup_centered_ratio()

##Initialize script with new ReplayData, using provided path to file.
func setup(s: String) -> void:
	#Only setup if replay isn't running (would cause a ton of errors otherwise)
	if !sim_active:
		#Ensure selected file was actually ReplayData
		if s.contains("replay") and s.contains(".tres"):
			cur_data = ResourceLoader.load(s)
			Global.cur_data = cur_data.event_data
			Global.rng.seed = cur_data.rng_seed
			update()
			event_queue = cur_data.events
		else:
			#If selected file isn't ReplayData, show warning message describing such
			btn_warn(3)
	else:
		#If replay is active, show warning message describing such
		btn_warn(2)

##Update the information text labels in the top right corner of the screen.
func update() -> void:
	%Date.text = cur_data.date
	%Seed.text = str(cur_data.rng_seed)
	%Frame.text = str(cur_data.frames)
	%Time.text = str(Global.round_to_dec(cur_data.seconds, 2))

func _on_start_pressed() -> void:
	#Check that ReplayData was selected first
	if cur_data:
		#Check that replay isn't active (would cause a ton of errors otherwise)
		if !sim_active:
			sim_active = true
		else:
			#If replay is active, show warning message describing such
			btn_warn(1)
	else:
		#If not, show warning message describing such
		btn_warn(0)

func _physics_process(_delta: float) -> void:
	#Only process if replay is set to be active
	if sim_active:
		#Check that new frame actually exists (there should be a valid array entry for it)
		if frame >= cur_data.camera_transform.size():
			sim_active = false
			%Scroll.vertical_scroll_mode = %Scroll.SCROLL_MODE_AUTO
		else:
			#If not, process current frame and check if event text should be down
			process_frame(frame)
			try_events_on_this_frame()
			frame += 1 #Increment frame index afterwards for next physics frame

##Update controller and camera transforms using current frame's information.
func process_frame(f: int) -> void:
	#Process controller and camera transforms
	%XRCamera3D.transform = cur_data.camera_transform[f]
	%LeftHand.transform = cur_data.controller_transform_left[f]
	%RightHand.transform = cur_data.controller_transform_right[f]

func _on_reset_pressed() -> void:
	#Reset global vars, reload Simulator scene (clean slate restart)
	Global.whack_active = false
	Global.score = 0
	get_tree().reload_current_scene()

#Logic for showing button descriptions on hover
func _on_load_mouse_entered() -> void:
	btn_desc(0)
func _on_start_mouse_entered() -> void:
	btn_desc(1)
func _on_reset_mouse_entered() -> void:
	btn_desc(2)
func _on_camera_mouse_entered() -> void:
	btn_desc(4)

#Logic for hiding button descriptions on hover end
func _on_load_mouse_exited() -> void:
	btn_desc(3)
func _on_start_mouse_exited() -> void:
	btn_desc(3)
func _on_reset_mouse_exited() -> void:
	btn_desc(3)
func _on_camera_mouse_exited() -> void:
	btn_desc(3)

##Attempts to add event text to screen if there are TrialEvents for this frame.
func try_events_on_this_frame() -> void:
	var a : Array[TrialEvent] #String array for possible events this frame.
	
	#Loop through all events, append to a if frame matches current frame.
	for e in event_queue:
		if frame == e.frame:
			a.append(e)
	
	#Loop through all queued events for this frame and add to UI.
	if a.size() > 0: #Only try to do so though if array is populated!
		for s in a:
			add_event_to_ui(s)

##Adds the provided TrialEvent to the screen, via EventTxt instance.
func add_event_to_ui(s: TrialEvent) -> void:
	var txt : EventTxt = EventTxt.new()
	txt.setup(s)
	%Events.add_child(txt)
	%Scroll.set_deferred("scroll_vertical", %Scroll.get_v_scroll_bar().max_value)

func _on_camera_pressed() -> void:
	#Flip camera iew vstate (which should always happen)
	try_cam_change.emit()
	$Controls.visible = !$Controls.visible

func _on_back_pressed() -> void:
	#Return to Opening menu
	get_tree().change_scene_to_file("res://UI/Opening/opening.tscn")

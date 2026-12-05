class_name ReplayMgr extends Node3D
#ReplayMgr handles gathering, processing, and saving data for replay files.

##Whether or not replay is running.
var replay_running : bool = false
##Current ReplayData to save information to.
var cur_data : ReplayData
##Current frame of gameplay.
var frame : int = 0
##Current time so far in gameplay.
var time : float = 0.0

##Current world position of left controller, for this frame. For calculating velocity.
var cur_pos_left : Vector3
##Last world position of left controller, from last frame. For calculating velocity.
var last_pos_left : Vector3
##Current world position of right controller, for this frame. For calculating velocity.
var cur_pos_right : Vector3
##Last world position of right controller, from last frame. For calculating velocity.
var last_pos_right : Vector3

##Current event array for saving information every frame to.
var frame_data : Array[TrialEvent]

func _ready() -> void:
	#Save reference to self in Global, start replay processing
	Global.replay_mgr = self
	replay_start()

#To ensure we always stop the replay and save data when we exit, bind to this function.
#What this does is, if the game every closes (scene change or ALT + F4), stop and save.
func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		replay_stop()
		get_tree().quit() # default behavior

##Begin replay data processing.
func replay_start() -> void:
	#Don't do anything if replay is already running, to avoid accidental new data refs.
	if !replay_running:
		cur_data = ReplayData.new()
		cur_data.rng_seed = Global.rng.seed
		replay_running = true

##Stop replay data processing and save information to relevant files.
func replay_stop() -> void:
	#Don't do anything if replay isn't already running
	if replay_running:
		replay_running = false
		
		#Save system time and path to short var names
		var t := Time.get_date_string_from_system()
		var s := "user://replays/replay_" + t + "_" + str(Global.rng.seed) + ".tres"
		
		#Set information in ReplayData
		cur_data.date = t
		cur_data.frames = cur_data.camera_transform.size()
		cur_data.seconds = time
		cur_data.event_data = Global.cur_data
		
		#Save ReplayData to file
		ResourceSaver.save(cur_data, s)
		
		#Also save data as CSV file
		CsvMgr.save_csv("replay_" + t + "_" + str(Global.rng.seed), cur_data.events)
		
		#Also save data gotten from every frame
		CsvMgr.save_csv("replay_" + t + "_" + str(Global.rng.seed) + "_" + "FrameData", frame_data)

func _physics_process(delta: float) -> void:
	#Don't do anything if replay isn't already running
	if replay_running:
		#Process controller and camera transforms
		cur_data.controller_transform_left.append(%LeftHand.transform)
		cur_data.controller_transform_right.append(%RightHand.transform)
		cur_data.camera_transform.append(%XRCamera3D.transform)
		
		#Determine controller velocity/speed
		last_pos_left = cur_pos_left
		cur_pos_left = %LeftHand.position
		last_pos_right = cur_pos_right
		cur_pos_right = %RightHand.position
		
		#Save information from this frame to frame data array
		var new : TrialEvent = TrialEvent.new()
		new.frame = frame
		new.game_time = time
		new.hand_left_transform = %LeftHand.transform
		new.hand_left_velocity = last_pos_left.distance_to(cur_pos_left)
		new.hand_right_transform = %RightHand.transform
		new.hand_right_velocity = last_pos_right.distance_to(cur_pos_left)
		new.cam_transform = %XRCamera3D.transform
		frame_data.append(new)
	
	#Increment frame, add to time, then round time to nearest decimal
	frame += 1
	time += delta
	time = Global.round_to_dec(time, 2)

##Adds event to replay information, provided a String describing the event is given.[br]
##Other information, like frame and transforms, are automatically saved as well.
func add_replay_event(s: String) -> void:
	#Don't do anything if replay isn't already running
	if replay_running:
		#Make new var ref for TrialEvent for convenience
		var new : TrialEvent = TrialEvent.new()
		
		#Save information to var ref
		new.frame = frame
		new.game_time = time
		new.what = s
		new.hand_left_transform = %LeftHand.transform
		new.hand_left_velocity = last_pos_left.distance_to(cur_pos_left)
		new.hand_right_transform = %RightHand.transform
		new.hand_right_velocity = last_pos_right.distance_to(cur_pos_left)
		new.cam_transform = %XRCamera3D.transform
		
		#Append var ref to replay events
		cur_data.events.append(new)

func _input(_event: InputEvent) -> void:
	#Input event for exiting back to Opening, bound to Escape key by default
	if Input.is_action_just_pressed("MainQuit"):
		replay_stop()
		get_tree().change_scene_to_file("res://UI/Opening/opening.tscn")

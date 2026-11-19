class_name ReplayMgr extends Node3D

var replay_running : bool = false
var cur_data : ReplayData
var frame : int = 0

var cur_pos_left : Vector3
var last_pos_left : Vector3
var cur_pos_right : Vector3
var last_pos_right : Vector3

var frame_data : Array[TrialEvent]

func _ready() -> void:
	Global.replay_mgr = self
	replay_start()

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		replay_stop()
		get_tree().quit() # default behavior

func replay_start() -> void:
	if !replay_running:
		cur_data = ReplayData.new()
		cur_data.rng_seed = Global.rng.seed
		replay_running = true

func replay_stop() -> void:
	if replay_running:
		replay_running = false
		var t := Time.get_date_string_from_system()
		var s := "user://replay_" + t + "_" + str(Global.rng.seed) + ".tres"
		cur_data.date = t
		cur_data.frames = cur_data.camera_transform.size()
		ResourceSaver.save(cur_data, s)
		
		#Also save data as CSV
		CsvMgr.save_csv("replay_" + t + "_" + str(Global.rng.seed), cur_data.events)
		
		#Also save data gotten from every frame
		CsvMgr.save_csv("replay_" + t + "_" + str(Global.rng.seed) + "_" + "FrameData", frame_data)

func _physics_process(_delta: float) -> void:
	##Process test numpad.
	#for i in range(1, 10):
		#var input : bool = Input.is_action_just_pressed("test" + str(i))
		#if input:
			#$Objects/Board.test_hit(i-1)
			#if replay_running:
				#add_replay_event("Input "+'test'+str(i)+" made.")
		#if replay_running:
			#cur_data.get("input_test" + str(i)).append(input)
	#
	##Process test start.
	#if Input.is_action_just_pressed("testStart"):
		#$Objects/Board.start_game()
		#if replay_running:
			#add_replay_event("Input 'testStart' made.")
	#if replay_running:
		#cur_data.input_testStart.append(Input.is_action_just_pressed("testStart"))
		#frame += 1
	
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
		#new.hand_left_gesture = str(%LeftHand.pose.name)
		new.hand_left_velocity = last_pos_left.distance_to(cur_pos_left)
		new.hand_right_transform = %RightHand.transform
		#new.hand_right_gesture = str(%RightHand.pose.name)
		new.hand_right_velocity = last_pos_right.distance_to(cur_pos_left)
		new.cam_transform = %XRCamera3D.transform
		frame_data.append(new)
		
		frame += 1

var time : float = 0.0
func _process(delta: float) -> void:
	time += delta

func add_replay_event(s: String) -> void:
	if replay_running:
		var new : TrialEvent = TrialEvent.new()
		new.frame = frame
		new.game_time = time
		new.what = s
		new.hand_left_transform = %LeftHand.transform
		#new.hand_left_gesture = str(%LeftHand.get_pose().name)
		new.hand_left_velocity = last_pos_left.distance_to(cur_pos_left)
		new.hand_right_transform = %RightHand.transform
		#new.hand_right_gesture = str(%RightHand.get_pose().name)
		new.hand_right_velocity = last_pos_right.distance_to(cur_pos_left)
		new.cam_transform = %XRCamera3D.transform
		cur_data.events.append(new)

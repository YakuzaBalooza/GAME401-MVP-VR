extends Node3D

var replay_running : bool = false
var cur_data : ReplayData

func _physics_process(_delta: float) -> void:
	#Add new input data to replay data.
	
	#Process test numpad.
	for i in range(1, 10):
		var input : bool = Input.is_action_just_pressed("test" + str(i))
		if input:
			$Objects/Board.test_hit(i-1)
		if replay_running:
			cur_data.get("input_test" + str(i)).append(input)
	
	#Process test start.
	if Input.is_action_just_pressed("testStart"):
		$Objects/Board.start_game()
	if replay_running:
		cur_data.input_testStart.append(Input.is_action_just_pressed("testStart"))

func _on_replay_start_pressed() -> void:
	if !replay_running:
		cur_data = ReplayData.new()
		cur_data.rng_seed = Global.rng.seed
		replay_running = true

func _on_replay_end_pressed() -> void:
	if replay_running:
		replay_running = false
		ResourceSaver.save(cur_data, "user://replayData/replay_" + str(Global.rng.seed) + ".tres")

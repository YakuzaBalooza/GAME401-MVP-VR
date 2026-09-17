extends Node3D

func _ready() -> void:
	var i : int = 0
	for c in $Items.get_children():
		c.index = i
		i += 1

func test_hit(i: int) -> void:
	$Items.get_child(i).try_hit()

func start_game() -> void:
	if !Global.whack_active:
		Global.whack_active = true
		Global.score = 0
		$WhackTimer.start()
		for c in $Items.get_children():
			c.start()
		if Global.replay_mgr:
			Global.replay_mgr.add_replay_event("Starting whack-a-mole.")

func _process(_delta: float) -> void:
	if Global.whack_active:
		Global.whack_time_left = $WhackTimer.time_left
	%Score.text = str(Global.score)
	%Time.text = str(int(Global.whack_time_left))

func _on_whack_timer_timeout() -> void:
	stop_game()

func stop_game() -> void:
	Global.whack_active = false
	if Global.replay_mgr:
			Global.replay_mgr.add_replay_event("Ending whack-a-mole.")

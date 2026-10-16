extends Node3D

@export var BtnMatOff : Material
@export var BtnMatOn : Material

func _ready() -> void:
	var i : int = 0
	for c in $Items.get_children():
		c.index = i
		i += 1
	update_mat(false)

func update_mat(on: bool) -> void:
	if on:
		%Mesh.set_surface_override_material(0, BtnMatOn)
	else:
		%Mesh.set_surface_override_material(0, BtnMatOff)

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
		update_mat(true)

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
	update_mat(false)

func _on_area_3d_body_entered(_body: Node3D) -> void:
	start_game()

func _on_area_3d_area_entered(_area: Area3D) -> void:
	start_game()

func init_event_data(data: EventData) -> void:
	for d in data.events:
		$Items.get_child(d.item_id).events.append(d)

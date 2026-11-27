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
		if Global.replay_mgr:
			Global.replay_mgr.add_replay_event("Starting whack-a-mole.")
		update_mat(true)
		event_step()

var event_id : int = 0
func event_step() -> void:
	event_id = 0
	for event in Global.cur_data.events:
		var item : Item = $Items.get_child(event.item_id)
		item.process_event(event)
		event_id += 1
		await get_tree().create_timer(Global.cur_data.ItemActDelay).timeout
	stop_game()
	
	#if event_id < Global.cur_data.events.size():
		#var event : ItemEvent = Global.cur_data.events[event_id]
		#var item : Item = $Items.get_child(event.item_id)
		#item.process_event(event)
		#event_id += 1
		#await get_tree().create_timer(Global.cur_data.ItemActDelay).timeout
	#else:
		#stop_game()
		#event_id = 0

func _process(_delta: float) -> void:
	%Score.text = str(Global.score)
	%ScoreTotal.text = str(event_id)

func stop_game() -> void:
	Global.whack_active = false
	if Global.replay_mgr:
		Global.replay_mgr.add_replay_event("Ending whack-a-mole.")
	update_mat(false)

func _on_area_3d_body_entered(_body: Node3D) -> void:
	start_game()

func _on_area_3d_area_entered(_area: Area3D) -> void:
	start_game()

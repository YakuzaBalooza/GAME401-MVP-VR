extends Node3D
#Board handles game start/end and cycling through provided ItemEvents.

##The material for the start button, when it is off.
@export var BtnMatOff : Material
##The material for the start button, when it is on.
@export var BtnMatOn : Material

func _ready() -> void:
	#Set index vars in Item children and initialize with off material.
	var i : int = 0
	for c in $Items.get_children():
		c.index = i
		i += 1
	update_mat(false)

##Update the material used for the button, based on "on" true/false input.
func update_mat(on: bool) -> void:
	if on:
		%Mesh.set_surface_override_material(0, BtnMatOn)
	else:
		%Mesh.set_surface_override_material(0, BtnMatOff)

##Starts the whack-a-mole game, including beginning the cycle of ItemEvents.
func start_game() -> void:
	#Don't do anything if game is already active
	if !Global.whack_active:
		Global.whack_active = true
		Global.score = 0
		if Global.replay_mgr:
			Global.replay_mgr.add_replay_event("Starting whack-a-mole.")
		update_mat(true)
		event_step()

##Current step through ItemEvents.
var event_id : int = 0
##Steps through and processes each event in provided ItemEvents.
func event_step() -> void:
	event_id = 0
	for event in Global.cur_data.events:
		var item : Item = $Items.get_child(event.item_id)
		item.process_event(event)
		event_id += 1
		await get_tree().create_timer(Global.cur_data.ItemActDelay).timeout
	stop_game()

func _process(_delta: float) -> void:
	#Update text labels based on score vars
	%Score.text = str(Global.score)
	%ScoreTotal.text = str(event_id)

##Stops the whack-a-mole game.
func stop_game() -> void:
	Global.whack_active = false
	update_mat(false)
	
	#If ReplayMgr valid (safety check), add "ending" event.
	if Global.replay_mgr:
		Global.replay_mgr.add_replay_event("Ending whack-a-mole.")

#Functions for start button collision
func _on_area_3d_body_entered(_body: Node3D) -> void:
	start_game()
func _on_area_3d_area_entered(_area: Area3D) -> void:
	start_game()

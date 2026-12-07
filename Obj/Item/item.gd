class_name Item extends Node3D
#Items are what pop out of the whack-a-mole holes.

##Reference to AnimationPlayer child, for convenience.
@onready var anim := $AnimationPlayer

##The length of the MeshRes array in meshes. Unused?
var mesh_length : int = 0

##Whether or not this Item is currently risen and thus interactable.
var risen : bool = false

##Sound to play when this Item rises from the hole.
@export var SfxRise : AudioStream
##Sound to play when this Item is hit by the player.
@export var SfxHit : AudioStream

##This Item's position on the board, left to right top to bottom.
var index : int = 0

##The current ItemEvent being processed by this Item.
var cur_event : ItemEvent

func _ready() -> void:
	#Hide Root, update length of meshes array
	$Root.hide()
	mesh_length = Data.MeshRes.size() - 1

##Begin processing provided ItemEvent.
func process_event(data: ItemEvent) -> void:
	cur_event = data
	%Mesh.rotation = Data.Rotations[cur_event.rotation]
	%Mesh.mesh = Data.MeshRes[cur_event.mesh]
	do_rise()

##Rise up and allow to be hit.
func do_rise() -> void:
	if Global.whack_active:
		if Global.replay_mgr:
			Global.replay_mgr.add_replay_event("Item #"+str(index)+" is rising.")
		$Root.show()
		risen = true
		$Sfx.play_sound(SfxRise, 0.2)
		anim.play("Rise", -1, 1.0/cur_event.time_rise)
		await anim.animation_finished
		$ActionTimer.wait_time = cur_event.time_wait
		$ActionTimer.start()
		await $ActionTimer.timeout
		do_fall()

##Fall back down and hide after fall is complete.
##Can still be hit so long as the fall is still ongoing!
func do_fall() -> void:
	$ActionTimer.stop()
	anim.play("Fall", -1, 1.0/cur_event.time_fall)
	await anim.animation_finished
	risen = false
	$Root.hide()

##Attempt to hit this Item, if it has risen.
func try_hit(side: String) -> void:
	if risen:
		risen = false
		
		#Logic for saving hit event in ReplayMgr
		if Global.replay_mgr:
			var s : String = "Hit {0}, time left {1}, on side {2}"
			s = s.format([str(index), str($ActionTimer.time_left), side])
			Global.replay_mgr.add_replay_event(s)
		
		do_fall()
		Global.score += 1
		$Sfx.play_sound(SfxHit, 0.9)
		
		#EnvHole tween anim
		$EnvHole.scale = Vector3(1.2,0.5,1.2)
		var tween := create_tween()
		tween.tween_property($EnvHole, "scale", Vector3(.8,.8,.8), 0.5)

#Collision events for determining which side of Item was hit (relative to rotation)
func _on_area_3d_area_shape_entered(_area_rid: RID, _area: Area3D, _area_shape_index: int, local_shape_index: int) -> void:
	var shape := %Area3D.get_child(local_shape_index)
	try_hit(shape.name)
func _on_area_3d_body_shape_entered(_body_rid: RID, _body: Node3D, _body_shape_index: int, local_shape_index: int) -> void:
	var shape := %Area3D.get_child(local_shape_index)
	try_hit(shape.name)

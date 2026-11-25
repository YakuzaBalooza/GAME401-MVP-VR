class_name Item extends Node3D
#Items are what pop out of the whack-a-mole holes.

@onready var anim := $AnimationPlayer

##The length of the MeshRes array in meshes.
var mesh_length : int = 0

##Whether or not this Item is currently risen and thus interactable.
var risen : bool = false

@export var SfxRise : AudioStream
@export var SfxHit : AudioStream

var index : int = 0

var cur_event : ItemEvent

func _ready() -> void:
	$Root.hide()
	mesh_length = Data.MeshRes.size() - 1

func _physics_process(_delta: float) -> void:
	#%Mesh.rotation.z += delta * 2 #Disabled due to adding variability
	if %Area3D.get_overlapping_areas().size() > 0:
		try_hit(%Area3D.get_overlapping_areas()[0].position)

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

func _on_area_3d_body_entered(body: Node3D) -> void:
	try_hit(body.global_position)

func try_hit(p: Vector3) -> void:
	if risen:
		risen = false
		var dot : Vector3 = (%Mesh.global_position - p).normalized().snappedf(1.0)
		var side : String = ""
		match dot:
			Vector3.LEFT:
				side = "Left"
			Vector3.RIGHT:
				side = "Right"
			Vector3.UP:
				side = "Up"
			Vector3.DOWN:
				side = "Down"
			Vector3.FORWARD:
				side = "Forward"
			Vector3.BACK:
				side = "Back"
		print(str(dot) + ": " + side)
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

func _on_area_3d_area_entered(area: Area3D) -> void:
	try_hit(area.position)

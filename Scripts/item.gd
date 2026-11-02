class_name Item extends Node3D
#Items are what pop out of the whack-a-mole holes.

@onready var anim := $AnimationPlayer

##Reference to MeshData resource for random Item meshes.
@export var meshes : MeshData
##Reference to RotData, for rotations.
@export var rots : RotData
##The length of the MeshRes array in meshes.
var mesh_length : int = 0

##Whether or not this Item is currently risen and thus interactable.
var risen : bool = false
##The random range of time (in seconds) to wait before rising again.
@export var RandomDelayTime : Vector2 = Vector2(2.0, 10.0)

@export var SfxRise : AudioStream
@export var SfxHit : AudioStream

var index : int = 0

var events : Array[ItemEvent]
var ev_id : int = 0

func _ready() -> void:
	$Root.hide()
	mesh_length = meshes.MeshRes.size() - 1

func _physics_process(delta: float) -> void:
	%Mesh.rotation.z += delta * 2
	if %Area3D.get_overlapping_areas().size() > 0:
		try_hit(%Area3D.get_overlapping_areas()[0].position)

##Start normal gameplay loop.
func start() -> void:
	process_event()

func _on_timer_timeout() -> void:
	if Global.whack_active:
		process_event()

func process_event() -> void:
	var e : ItemEvent = events[ev_id]
	$Timer.wait_time = e.time_rise + e.time_wait + e.time_fall + e.time_delay
	%Mesh.rotation = rots.Rotations.find_key(events[ev_id].rotation)
	%Mesh.mesh = meshes.MeshRes.find_key(events[ev_id].mesh)
	do_rise()
	$Timer.start()
	await $Timer.timeout
	ev_id += 1

##Rise up and allow to be hit.
func do_rise() -> void:
	if Global.whack_active:
		if Global.replay_mgr:
			Global.replay_mgr.add_replay_event("Item #"+str(index)+" is rising.")
		$Root.show()
		risen = true
		$Sfx.play_sound(SfxRise, 0.2)
		anim.play("Rise", -1, 1.0/events[ev_id].time_rise)
		await anim.animation_finished
		$ActionTimer.wait_time = events[ev_id].time_wait
		await $ActionTimer.timeout
		do_fall()

##Fall back down and hide after fall is complete.
##Can still be hit so long as the fall is still ongoing!
func do_fall() -> void:
	anim.play("Fall", -1, 1.0/events[ev_id].time_fall)
	await anim.animation_finished
	risen = false
	$Root.hide()

func _on_area_3d_body_entered(body: Node3D) -> void:
	try_hit(body.position)

func try_hit(p: Vector3) -> void:
	if risen:
		risen = false
		if Global.replay_mgr:
			Global.replay_mgr.add_replay_event("Hit #" + str(index) + " at " + str(p) +
			", " + str(2.0 - $Timer.time_left) + "sec since rise.")
		do_fall()
		Global.score += 1
		$Sfx.play_sound(SfxHit, 0.9)
		#EnvHole tween anim
		$EnvHole.scale = Vector3(1.2,0.5,1.2)
		var tween := create_tween()
		tween.tween_property($EnvHole, "scale", Vector3(.8,.8,.8), 0.5)

func _on_area_3d_area_entered(area: Area3D) -> void:
	try_hit(area.position)

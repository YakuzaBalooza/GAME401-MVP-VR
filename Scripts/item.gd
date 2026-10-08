class_name Item extends Node3D
#Items are what pop out of the whack-a-mole holes.

@onready var anim := $AnimationPlayer

##Reference to MeshData resource for random Item meshes.
@export var meshes : MeshData
##The length of the MeshRes array in meshes.
var mesh_length : int = 0

##Whether or not this Item is currently risen and thus interactable.
var risen : bool = false
##The random range of time (in seconds) to wait before rising again.
@export var RandomDelayTime : Vector2 = Vector2(2.0, 10.0)

@export var SfxRise : AudioStream
@export var SfxHit : AudioStream

var index : int = 0

func _ready() -> void:
	$Root.hide()
	mesh_length = meshes.MeshRes.size() - 1

func _physics_process(delta: float) -> void:
	%Mesh.rotation.z += delta * 2
	if %Area3D.get_overlapping_areas().size() > 0:
		try_hit(%Area3D.get_overlapping_areas()[0].position)

##Start normal gameplay loop.
func start() -> void:
	random_wait()

##Rise up and allow to be hit.
func do_rise() -> void:
	if Global.whack_active:
		if Global.replay_mgr:
			Global.replay_mgr.add_replay_event("Item #"+str(index)+" is rising.")
		$Root.show()
		risen = true
		%Mesh.mesh = meshes.MeshRes[Global.rng.randi_range(0, mesh_length)]
		$Sfx.play_sound(SfxRise, 0.2)
		anim.play("Rise")
		await anim.animation_finished
		$Timer.start(2.0)
		await $Timer.timeout
		if risen:
			do_fall(false)

##Fall back down and hide after fall is complete.
##Can still be hit so long as the fall is still ongoing!
func do_fall(_fast: bool) -> void:
	anim.play("Fall")
	await anim.animation_finished
	risen = false
	$Root.hide()
	random_wait()

##Wait a random amount of time (via RandomDelayTime range) before rising again.
func random_wait() -> void:
	if Global.whack_active:
		$Timer.start(Global.rng.randf_range(RandomDelayTime.x, RandomDelayTime.y))
		await $Timer.timeout
		do_rise()

func _on_area_3d_body_entered(body: Node3D) -> void:
	try_hit(body.position)

func try_hit(p: Vector3) -> void:
	if risen:
		risen = false
		if Global.replay_mgr:
			Global.replay_mgr.add_replay_event("Hit #" + str(index) + " at " + str(p) +
			", " + str(2.0 - $Timer.time_left) + "sec since rise.")
		do_fall(true)
		Global.score += 1
		$Sfx.play_sound(SfxHit, 0.9)
		#EnvHole tween anim
		$EnvHole.scale = Vector3(1.2,0.5,1.2)
		var tween := create_tween()
		tween.tween_property($EnvHole, "scale", Vector3(.8,.8,.8), 0.5)

func _on_area_3d_area_entered(area: Area3D) -> void:
	try_hit(area.position)

extends Node
#Global holds variables that multiple different scripts use.

##Reference to current RandomNumberGenerator (RNG).
var rng : RandomNumberGenerator
func _ready() -> void:
	#Save new RNG reference and given initial seed
	rng = RandomNumberGenerator.new()
	rng.seed = randi()

##The player's current score.
var score : int = 0

##Whether the whack-a-mole game is active or not.
var whack_active : bool = false

##The current ref to ReplayMgr.
var replay_mgr : ReplayMgr

##Current EventData loaded.
var cur_data : EventData

##Rounds given num to decimal place (digit).[br]
##[br]
##Sourced from: https://forum.godotengine.org/t/how-to-round-to-a-specific-decimal-place/27552/3
func round_to_dec(num, digit) -> float:
	return round(num * pow(10.0, digit)) / pow(10.0, digit)

##Rounds given Transform3D to decimal place (digit), for each axis.
func round_transform_to_dec(num: Transform3D, digit) -> Transform3D:
	var t : Transform3D = num
	t.basis.x.x = round(t.basis.x.x * pow(10.0, digit)) / pow(10.0, digit)
	t.basis.x.y = round(t.basis.x.y * pow(10.0, digit)) / pow(10.0, digit)
	t.basis.x.z = round(t.basis.x.z * pow(10.0, digit)) / pow(10.0, digit)
	t.basis.y.x = round(t.basis.y.x * pow(10.0, digit)) / pow(10.0, digit)
	t.basis.y.y = round(t.basis.y.y * pow(10.0, digit)) / pow(10.0, digit)
	t.basis.y.z = round(t.basis.y.z * pow(10.0, digit)) / pow(10.0, digit)
	t.basis.z.x = round(t.basis.z.x * pow(10.0, digit)) / pow(10.0, digit)
	t.basis.z.y = round(t.basis.z.y * pow(10.0, digit)) / pow(10.0, digit)
	t.basis.z.z = round(t.basis.z.z * pow(10.0, digit)) / pow(10.0, digit)
	return t

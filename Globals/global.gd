extends Node

var rng : RandomNumberGenerator
func _ready() -> void:
	rng = RandomNumberGenerator.new()
	rng.seed = randi()
	print(str(rng.seed))

var time_elapsed : float = 0.0
func _process(delta: float) -> void:
	time_elapsed += delta

##The player's current score.
var score : int = 0

##Whether the whack-a-mole game is active or not.
var whack_active : bool = false
##The current time left for whack-a-mole.
var whack_time_left : float = 0.0

##The current ref to ReplayMgr.
var replay_mgr : ReplayMgr

##Current data to edit in Event Editor.
var cur_data : EventData

#Sourced from: https://forum.godotengine.org/t/how-to-round-to-a-specific-decimal-place/27552/3
func round_to_dec(num, digit) -> float:
	return round(num * pow(10.0, digit)) / pow(10.0, digit)

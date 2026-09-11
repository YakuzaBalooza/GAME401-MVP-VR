extends Node

var rng : RandomNumberGenerator
func _ready() -> void:
	rng = RandomNumberGenerator.new()
	rng.seed = hash("test")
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

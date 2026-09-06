extends Node

var time_elapsed : float = 0.0
func _process(delta: float) -> void:
	time_elapsed += delta

##The player's current score.
var score : int = 0

##Whether the whack-a-mole game is active or not.
var whack_active : bool = false

extends Node3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.whack_active = true
	for c in $Items.get_children():
		c.start()

func test_hit(i: int) -> void:
	$Items.get_child(i).try_hit()

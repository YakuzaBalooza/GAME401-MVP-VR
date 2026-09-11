extends Node3D

func _process(_delta: float) -> void:
	for i in range(1, 10):
		if Input.is_action_just_pressed("test" + str(i)):
			$Objects/Board.test_hit(i-1)
	if Input.is_action_just_pressed("testStart"):
		$Objects/Board.start_game()

extends Control

func _process(_delta: float) -> void:
	%Score.text = str(Global.score)
	%Time.text = str(int(Global.whack_time_left))

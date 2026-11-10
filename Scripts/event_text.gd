class_name EventTxt extends Label

func setup(s: TrialEvent) -> void:
	text += str(s.frame) + ", " + str(s.game_time)
	text += " - "
	text += s.what

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var tween := create_tween()
	offset_transform_scale = Vector2(1.0,1.2)
	tween.tween_property(self,"offset_transform_scale",Vector2(1.0,1.0),.2)

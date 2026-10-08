class_name EventTxt extends Label

func setup(s: String) -> void:
	var t := s
	var i : int = t.find(";")
	var frame_num : String = t.left(i)
	text += "Frame " + t.left(i)
	text += ", " + str(float(frame_num) * 1/60)
	#TODO: verify VR is actually at 60, maybe also save in event string game delta time and print here?
	text += " - "
	text += t.right(t.length() - (i+1))

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var tween := create_tween()
	offset_transform_scale = Vector2(1.0,1.2)
	tween.tween_property(self,"offset_transform_scale",Vector2(1.0,1.0),.2)

class_name EventTxt extends Label

func setup(s: String) -> void:
	var t := s
	var i : int = t.find(";")
	text += "Frame "
	text += t.left(i)
	text += " - "
	text += t.right(t.length() - (i+1))

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var tween := create_tween()
	scale = Vector2(1.0,1.2)
	tween.tween_property(self,"scale",Vector2(1.0,1.0),0.2)

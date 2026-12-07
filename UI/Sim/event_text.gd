class_name EventTxt extends Label
#EventTxt is the event message shown in the bottom left in the Simulator.

##Initialize by calculating the text to show using the given TrialEvent.
func setup(s: TrialEvent) -> void:
	text += str(s.frame) + ", " + str(s.game_time)
	text += " - "
	text += s.what

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Cosmetic tween animation, don't worry if it doesn't play (has no barring on other code)
	var tween := create_tween()
	offset_transform_scale = Vector2(1.0,1.2)
	tween.tween_property(self,"offset_transform_scale",Vector2(1.0,1.0),.2)

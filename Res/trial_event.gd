class_name TrialEvent extends Resource

##The frame this event occured on.
@export var frame : int = 0
##The game time this event occured at, gotten from delta calculation.
@export var game_time : float = 0.0
##Descriptor of event, formatted by event inducer.
@export var what : String = ""
##Transform of left hand (position and rotation used) at time of event.
@export var hand_left_transform : Transform3D
##Gesture made with left hand at time of event.
@export var hand_left_gesture : String
##Velocity magnitude of left hand.
@export var hand_left_velocity : float
##Transform of right hand (position and rotation used) at time of event.
@export var hand_right_transform : Transform3D
##Gesture made with right hand at time of event.
@export var hand_right_gesture : String
##Velocity magnitude of right hand.
@export var hand_right_velocity : float
##Transform of camera at time of event.
@export var cam_transform : Transform3D

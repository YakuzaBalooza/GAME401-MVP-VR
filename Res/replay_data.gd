class_name ReplayData extends Resource

##The RNG seed used in this replay.
@export var rng_seed : int
##The date this replay was saved. Used only in UI.
@export var date : String
##The length of this replay, in frames.
@export var frames : int

##The events that have occured in this replay, as a formatted String.
##Up to ";" indicates the frame of the event, with following text describing the event.
@export var events : Array[String]

##The inputs made this session; each index is a different physics frame.
@export var input_test1 : Array[bool]
@export var input_test2 : Array[bool]
@export var input_test3 : Array[bool]
@export var input_test4 : Array[bool]
@export var input_test5 : Array[bool]
@export var input_test6 : Array[bool]
@export var input_test7 : Array[bool]
@export var input_test8 : Array[bool]
@export var input_test9 : Array[bool]
@export var input_testStart : Array[bool]

@export var controller_transform_left : Array[Transform3D]
@export var controller_transform_right : Array[Transform3D]
@export var camera_transform : Array[Transform3D]

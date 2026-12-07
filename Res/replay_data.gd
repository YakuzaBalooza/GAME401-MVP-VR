class_name ReplayData extends Resource
#ReplayData holds information used by the Simulator for playing back an experiment.
#This includes the transforms of certain Nodes and the game events that were used.
#Misc. information, like the date of creation and duration of gameplay, is also saved.

##The RNG seed used in this replay.
@export var rng_seed : int
##The date this replay was saved. Used only in UI.
@export var date : String
##The length of this replay, in frames.
@export var frames : int
##The length of this replay, in seconds.
@export var seconds : float

##The events that have occurred in this replay, using a nested resource Array.
@export var events : Array[TrialEvent]

##The EventData resource used in this replay, saved when replay is saved.
@export var event_data : EventData

##Transform information per-frame for left controller.
@export var controller_transform_left : Array[Transform3D]
##Transform information per-frame for right controller.
@export var controller_transform_right : Array[Transform3D]
##Transform information per-frame for camera.
@export var camera_transform : Array[Transform3D]
